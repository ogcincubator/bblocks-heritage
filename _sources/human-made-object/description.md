## Heritage Human-Made Object

A `HumanMadeObject` is a heritage object known to be made by people: an artwork, a tool, a piece
of furniture, a decorative object, an architectural element. It is a profile of
[`heritage-object`](../heritage-object) that fixes `type` to `HumanMadeObject`
(`crm:E22_Human-Made_Object`) and adds an optional `productionPeriod` (`dct:created`).

Why a profile rather than the generic base: `E22` is a subclass of `E24 Physical Human-Made
Thing`, the domain of the CRM production properties (`P108i was produced by`), which a plain
`E19 Physical Object` does not have. Buildings and architectural spaces are also E22; they reach
it through their own `choType` and do not need this block.

The sibling profile for fossils, taxidermy and other specimens is
[`natural-specimen`](../natural-specimen).
