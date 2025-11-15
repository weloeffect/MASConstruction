// This company bids for all tasks
// Strategy: bids a random value

// Inclusion of standards agent's behavior to make agents able to work in an JaCaMo environment
{ include("$jacamoJar/templates/common-cartago.asl") }
// Inclusion of common behaviors for this application
{ include("common.asl") }

// initial belief
my_task("SitePreparation").
my_task("Floors").
my_task("Walls").
my_task("Roof").
my_task("WindowsDoors").
my_task("Plumbing").
my_task("ElectricalSystem").
my_task("Painting").

// initial goal to discover artifact
!start.
// PW2
!present.

// Presentation plan PW2
+!present
   <- .wait(500);  // Initial wait for giacomo to start
      for ( my_task(Task) ) {
         .send(giacomo, tell, my_task(Task))
      }.

// Failure plan: retry with exponential backoff
-!present[error(receiver_not_found)]
   <- .wait(1000);  // Wait longer on retry
      !present.

+auction_to_use(Task,ArtName)
   : my_task(Task)
   <- lookupArtifact(ArtName, ArtId);
      focus(ArtId).

+task(S)[artifact_id(Art)]
   <- .wait(math.random(500)+50);
      Bid = math.floor(math.random(10000))+800;
      //.print("my bid in auction artifact ", Art, " is ",Bid);
      bid( Bid )[artifact_id(Art)]. // recall that the artifact ignores if this
                                    // agent places a bid that is higher than
                                    // the current bid

/* plans for execution phase */

{ include("org_code.asl") }
{ include("skills.asl") }
