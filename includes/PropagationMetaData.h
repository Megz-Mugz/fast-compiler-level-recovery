struct PropagationMetaData {
    double ErrorPropagation = 0.0;
    double MaskedError = 0.0;
    double NonBenignError = 0.0;
    double CummulativePropagation = 0.0;

    // Performance estimates, in cycles
    double NumberOfCycles = 0.0;
    double CummulativeCycles = 0.0;

    // num. of times BB executes * (last instruction retired - first instruction dispatched)
  };