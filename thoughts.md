Regarding the NHS data problem, and in the spirit of brainstorming from your idea of starting with the patient instead of the systems, I again started by writing down what doesn’t work:

* (a) Integrating disparate NHS health systems is an n^2 problem, where n is the number of instances of each type of system. Each integration creates another security vulnerability, another data integrity issue, multifarious technical legacy difficulties, etc, and creates a fragile and unreliable system. It also does not provide any data fusion. [TODO create picture]
* (b) Replacing multiple systems with a single system has provably failed, wasted a lot of money, requires coordinated and fundamental operational migrations, user training, adoptions, contract renegotiations etc, creates massive and critical dependence on a single provider 

Separate Reading from Writing. Operational systems should always be responsible for creating the records (the “Writing”). But there are many consumers of the information who just need reliable, secure, integrated, harmonised, performant, presentation of the records, in many cases of a single patient at a time.

So: instead of a fully connected network (approach (a)), or replacing with a single system (approach (b)), imagine a star topology with a single patient at the centre.



Specialist, operational, interactive, and writable use with functionality built for particlar data types and user roles is not the same as read-only aggregated view. They are differe use-cases.


It’s not dependent on 

In the first instance, it does not require systems to change, impact contracts

It can be adopted progressively, with progressive benefit. Little big bang risk.

It is robust, and does not geo

It scales because it is distributed.

Risks from having it held centrally:
security
used for nefarious purposes
Leaked to AI providers or Palantir-like companies.

Each patient has their patient notes.

Patients already have a right to see their data. TODO:check

There are existing standards for structuring patient data which all medical systems should provide already. TODO: check


Is there a prototype or visual simulation to accompany this idea, help explain it, and show the weaknesses of the alternatives.

Divolved differnces...




What would a prototype look like?
