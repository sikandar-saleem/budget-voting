namespace :voting_phases do
  desc "Check active phases and transition them if conditions are met"
  task check_transitions: :environment do
    puts "Checking for phase transitions..."
    
    # Get all active phases
    active_phases = VotingPhase.where(status: 'active')
    
    active_phases.each do |phase|
      puts "Checking phase: #{phase.name} (ID: #{phase.id})"
      
      # Check if the phase has ended
      if phase.end_date <= Time.current
        puts "  Phase has ended. Completing..."
        if phase.complete!
          puts "  Phase completed successfully."
        else
          puts "  Failed to complete phase: #{phase.errors.full_messages.join(', ')}"
        end
        next
      end
      
      # Check for transitions with conditions
      phase.phase_transitions.each do |transition|
        puts "  Checking transition to #{transition.next_phase.name}"
        
        if transition.should_transition?
          puts "    Transition condition met. Completing current phase..."
          
          if phase.complete!
            puts "    Phase completed successfully."
            puts "    Activating next phase: #{transition.next_phase.name}"
            
            if transition.next_phase.activate!
              puts "    Next phase activated successfully."
            else
              puts "    Failed to activate next phase: #{transition.next_phase.errors.full_messages.join(', ')}"
            end
          else
            puts "    Failed to complete current phase: #{phase.errors.full_messages.join(', ')}"
          end
          
          # Only process one transition
          break
        end
      end
    end
    
    puts "Phase transition check completed."
  end
  
  desc "Activate phases that should start today"
  task activate_scheduled: :environment do
    puts "Checking for phases to activate..."
    
    # Get pending phases that should start today
    today = Date.current
    pending_phases = VotingPhase.where(status: 'pending')
                               .where('start_date <= ? AND end_date >= ?', today, today)
    
    pending_phases.each do |phase|
      # Only activate if it's the first phase or previous phase is completed
      if phase.previous_phase.nil? || phase.previous_phase.completed?
        puts "Activating phase: #{phase.name} (ID: #{phase.id})"
        
        if phase.activate!
          puts "  Phase activated successfully."
        else
          puts "  Failed to activate phase: #{phase.errors.full_messages.join(', ')}"
        end
      else
        puts "Skipping phase #{phase.name} (ID: #{phase.id}) because previous phase is not completed."
      end
    end
    
    puts "Phase activation check completed."
  end
end 