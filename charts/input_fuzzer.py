from typing import List

def lulesh_ga_fuzzer(default_inputs: list[tuple[str, int]] = 
    [("-s", 5), ("-i", 5), ("-r", 1), ("-b", 0), ("-c", 0)]) -> set[tuple[int]]:
    
    # TODO replace later, for now encode hard min & maxes for each parameter
    arg_min_max = {
        ("-s", 2, 8),
        ("-i", 2, 6),
        ("-r", 1, 11),
        ("-b", 0, 2),
        ("-c", 0, 5),
    }
    
    for evolution in range(100):

        '''
        pick 2 random parents from the set of parents
            - ensure 2 distinct parents
            - these 2 will serve as parents for this generation
        
        crossover:
        combine different attributes of the parent's traits on the child
            - randomize which traits get passed down from what parent, shouldn't always be constant
            
        mutation:
            - take the child's current traits, and randomly decide if that argument is going to get "mutated"
        
        from there, add this new argument to a set of parents
        '''
    
    # return the set of outputs
    
    