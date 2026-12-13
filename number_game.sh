#!/bin/bash



# Number Guessing Game (Bash Script)



while true

do



    clear
    
    
    
        echo "======================================"
        
            echo "       NUMBER GUESSING GAME"
            
                echo "======================================"
                
                
                
                    echo
                    
                        echo "Select Difficulty Level:"
                        
                            echo "1. Easy (10 Attempts)"
                            
                                echo "2. Medium (7 Attempts)"
                                
                                    echo "3. Hard (5 Attempts)"
                                    
                                        echo "4. Exit"
                                        
                                            echo
                                            
                                            
                                            
                                                read -p "Enter your choice: " choice
                                                
                                                
                                                
                                                    # Select Difficulty Level
                                                    
                                                    
                                                    
                                                        case $choice in
                                                        
                                                        
                                                        
                                                                1)
                                                                
                                                                            max_attempts=10
                                                                            
                                                                                        ;;
                                                                                        
                                                                                        
                                                                                        
                                                                                                2)
                                                                                                
                                                                                                            max_attempts=7
                                                                                                            
                                                                                                                        ;;
                                                                                                                        
                                                                                                                        
                                                                                                                        
                                                                                                                                3)
                                                                                                                                
                                                                                                                                            max_attempts=5
                                                                                                                                            
                                                                                                                                                        ;;
                                                                                                                                                        
                                                                                                                                                        
                                                                                                                                                        
                                                                                                                                                                4)
                                                                                                                                                                
                                                                                                                                                                            echo "Thank you for playing!"
                                                                                                                                                                            
                                                                                                                                                                                        exit
                                                                                                                                                                                        
                                                                                                                                                                                                    ;;
                                                                                                                                                                                                    
                                                                                                                                                                                                    
                                                                                                                                                                                                    
                                                                                                                                                                                                            *)
                                                                                                                                                                                                            
                                                                                                                                                                                                                        echo "Invalid choice! Try again."
                                                                                                                                                                                                                        
                                                                                                                                                                                                                                    read -p "Press Enter to continue..."
                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                continue
                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                            ;;
                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                esac
                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                    # Generate Random Number
                                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                        number=$((RANDOM % 100 + 1))
                                                                                                                                                                                                                                                                        
                                                                                                                                                                                                                                                                        
                                                                                                                                                                                                                                                                        
                                                                                                                                                                                                                                                                            attempts=$max_attempts
                                                                                                                                                                                                                                                                                won=0
                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                    echo
                                                                                                                                                                                                                                                                                        echo "Guess a number between 1 and 100."
                                                                                                                                                                                                                                                                                            echo "You have $attempts attempts."
                                                                                                                                                                                                                                                                                                echo
                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                    # Start Guessing Loop
                                                                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                                                        while (( attempts > 0 ))
                                                                                                                                                                                                                                                                                                            do
                                                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                                                                    read -p "Enter your guess: " guess
                                                                                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                                                                            # Check Valid Input
                                                                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                                                                                    if ! [[ "$guess" =~ ^[0-9]+$ ]] || (( guess < 1 || guess > 100 ))
                                                                                                                                                                                                                                                                                                                                            then
                                                                                                                                                                                                                                                                                                                                                        echo "Invalid input! Enter a number between 1 and 100."
                                                                                                                                                                                                                                                                                                                                                                    echo
                                                                                                                                                                                                                                                                                                                                                                                continue
                                                                                                                                                                                                                                                                                                                                                                                        fi
                                                                                                                                                                                                                                                                                                                                                                                        
                                                                                                                                                                                                                                                                                                                                                                                                # Compare Guess 
        if (( guess == number ))
                then
                            echo "Congratulations! Correct Guess!"
                                        won=1
                                                    break
                                                    
                                                            elif (( guess < number ))
                                                                    then
                                                                                echo "Too Low! Try a bigger number."
                                                                                
                                                                                        else
                                                                                                    echo "Too High! Try a smaller number."
                                                                                                            fi
                                                                                                            
                                                                                                                    # Decrease Attempts
                                                                                                                    
                                                                                                                            attempts=$((attempts - 1))
                                                                                                                            
                                                                                                                                    echo "Attempts remaining: $attempts"
                                                                                                                                            echo
                                                                                                                                            
                                                                                                                                                done
                                                                                                                                                
                                                                                                                                                    # Display Final Result
                                                                                                                                                    
                                                                                                                                                        echo
                                                                                                                                                            echo "======================================"
                                                                                                                                                            
                                                                                                                                                                if (( won == 1 ))
                                                                                                                                                                    then
                                                                                                                                                                            echo "              YOU WON!"
                                                                                                                                                                                    score=$((attempts * 10))
                                                                                                                                                                                            echo "Your Score: $score"
                                                                                                                                                                                            
                                                                                                                                                                                                else
                                                                                                                                                                                                        echo "             GAME OVER!"
                                                                                                                                                                                                                echo "The correct number was: $number"
                                                                                                                                                                                                                        echo "Your Score: 0"
                                                                                                                                                                                                                        
                                                                                                                                                                                                                            fi
                                                                                                                                                                                                                            
                                                                                                                                                                                                                                echo "======================================"
                                                                                                                                                                                                                                
                                                                                                                                                                                                                                    # Play Again Option
                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                        echo
                                                                                                                                                                                                                                            read -p "Do you want to play again? (y/n): " again
                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                if [[ "$again" != "y" && "$again" != "Y" ]]
                                                                                                                                                                                                                                                    then
                                                                                                                                                                                                                                                            echo
                                                                                                                                                                                                                                                                    echo "Thank you for playing!"
                                                                                                                                                                                                                                                                            break
                                                                                                                                                                                                                                                                                fi
                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                done
                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                                                                                            
                                                                                                                                                                                                       
                                                                                                                                                                                                                                                                            
