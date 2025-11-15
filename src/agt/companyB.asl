// This company bids for site preparation
// Strategy: decreasing its price by 150 until its minimal value

// Inclusion of standards agent's behavior to make agents able to work in an JaCaMo environment
{ include("$jacamoJar/templates/common-cartago.asl") }
// Inclusion of common behaviors for this application
{ include("common.asl") }

// initial belief
my_price(1500). 
my_task("SitePreparation").

// Presentation plan Pw2
+!present
   <- .wait(500);  // Initial wait for giacomo to start
      for ( my_task(Task) ) {
         .send(giacomo, tell, my_task(Task))
      }.

// Failure plan: retry with exponential backoff
-!present[error(receiver_not_found)]
   <- .wait(1000);  // Wait longer on retry
      !present.

// +auction_to_use(Task,ArtName)
//    : my_task(Task)
//    <- lookupArtifact(ArtName, ArtId);
//       focus(ArtId).

// aution + task PW3
+auction_to_use(Task,ArtName)
   : my_task(Task)
   <- lookupArtifact(ArtName, ArtId);
      focus(ArtId).
// Plan to bid when first observing the task property (initial bid check)
+task(Task)[artifact_id(Art)]
   : my_task(Task) &
     not i_am_winning(Art) &
     my_price(P) &
     sum_of_my_offers(Sum) &
     currentBid(V)[artifact_id(Art)] &
     P < Sum + V
   <- bid( math.max(V-10, P) )[artifact_id(Art)].

// initial goal to discover artifact
// !start.
// Presentation PW2
!present.
+currentBid(V)[artifact_id(Art)]        // there is a new value for current bid
    : not i_am_winning(Art) &           // I am not the winner
      my_price(P) & P < V               // I can offer a better bid
   <- //.print("my bid in auction artifact ", Art, " is ",math.max(V-150,P));
      bid( math.max(V-150,P) ).         // place my bid offering a cheaper service

/* plans for execution phase */

{ include("org_code.asl") }
{ include("skills.asl") }

