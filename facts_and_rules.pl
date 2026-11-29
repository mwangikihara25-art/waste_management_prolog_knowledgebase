% RESIDENTS
resident(john).
resident(mary).
resident(peter).

% WASTE GENERATION
produces_waste(john).
produces_waste(mary).
produces_waste(peter).

% WASTE DISPOSAL
improper_disposal(john).
improper_disposal(peter).
proper_disposal(mary).

% TYPES OF WASTE
plastic_waste(bottles).
organic_waste(food_remains).
paper_waste(cardboard).

% WASTE ACCUMULATION
accumulated_garbage(market).
accumulated_garbage(residential_area).

% WASTE COLLECTION
collects_waste(peter).

% RECYCLING
recycles_waste(mary).

% WASTE REPORTING
reports_waste(john).

% A resident who produces waste contributes to waste generation.
contributes_to_waste(X) :-
    resident(X),
    produces_waste(X).

% A person who disposes of waste improperly contributes
% to the waste management problem.
contributes_to_problem(X) :-
    resident(X),
    improper_disposal(X).

% Accumulated garbage attracts pests.
attracts_pests(X) :-
    accumulated_garbage(X).

% Accumulated garbage can cause environmental pollution.
causes_pollution(X) :-
    accumulated_garbage(X).

% Plastic waste can block drainage.
blocks_drainage(X) :-
    plastic_waste(X).

% A resident who recycles waste practices proper waste management.
good_waste_practice(X) :-
    resident(X),
    recycles_waste(X).

% A resident who reports waste participates in waste management.
participates_in_management(X) :-
    resident(X),
    reports_waste(X).

% A resident who collects waste helps manage waste.
helps_manage_waste(X) :-
    resident(X),
    collects_waste(X).

    