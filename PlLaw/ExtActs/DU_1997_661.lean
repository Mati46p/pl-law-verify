import PlLaw.Ext

/-! DU/1997/661: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_661
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/174" => .uchylony
  | "DU/1950/409" => .uchylony
  | "DU/1956/92" => .uchylony
  | "DU/1962/151" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1990/506" => .uchylony
  | "DU/1991/194" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1993/250" => .uchylony
  | "DU/1993/60" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/474" => .uchylony
  | "DU/1995/682" => .uchylony
  | "DU/1995/684" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/175" => .uchylony
  | "DU/1996/34" => .uchylony
  | "DU/1996/402" => .uchylony
  | "DU/1996/459" => .uchylony
  | "DU/1996/646" => .obowiazujacy
  | "DU/1996/687" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/467" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/502" => .uchylony
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/569" => .obowiazujacy
  | "DU/1997/590" => .uchylony
  | "DU/1997/591" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/591"⟩, ⟨0, "DU/1996/110"⟩, ⟨126, "DU/1971/114"⟩, ⟨126, "DU/1982/125"⟩, ⟨126, "DU/1983/203"⟩, ⟨126, "DU/1985/60"⟩, ⟨126, "DU/1985/100"⟩, ⟨126, "DU/1986/193"⟩, ⟨126, "DU/1988/135"⟩, ⟨126, "DU/1989/180"⟩, ⟨126, "DU/1990/422"⟩, ⟨126, "DU/1992/101"⟩, ⟨126, "DU/1994/600"⟩, ⟨126, "DU/1995/29"⟩, ⟨126, "DU/1995/310"⟩, ⟨126, "DU/1997/349"⟩, ⟨126, "DU/1997/539"⟩, ⟨126, "DU/1997/602"⟩, ⟨127, "DU/1991/464"⟩, ⟨127, "DU/1992/254"⟩, ⟨127, "DU/1994/3"⟩, ⟨127, "DU/1994/163"⟩, ⟨127, "DU/1997/272"⟩, ⟨128, "DU/1992/254"⟩, ⟨128, "DU/1994/3"⟩, ⟨128, "DU/1994/163"⟩, ⟨128, "DU/1994/591"⟩, ⟨128, "DU/1996/110"⟩, ⟨135, "DU/1994/265"⟩, ⟨135, "DU/1997/569"⟩, ⟨136, "DU/1994/535"⟩, ⟨136, "DU/1996/646"⟩, ⟨141, "DU/1997/554"⟩, ⟨144, "DU/1996/110"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1991/408"⟩, ⟨0, "DU/1992/315"⟩, ⟨0, "DU/1995/682"⟩, ⟨126, "DU/1981/124"⟩, ⟨126, "DU/1983/35"⟩, ⟨126, "DU/1984/275"⟩, ⟨126, "DU/1988/324"⟩, ⟨126, "DU/1990/297"⟩, ⟨126, "DU/1990/504"⟩, ⟨126, "DU/1991/332"⟩, ⟨126, "DU/1991/408"⟩, ⟨126, "DU/1997/369"⟩, ⟨127, "DU/1991/194"⟩, ⟨127, "DU/1996/175"⟩, ⟨127, "DU/1996/402"⟩, ⟨127, "DU/1997/467"⟩, ⟨127, "DU/1985/170"⟩, ⟨128, "DU/1990/385"⟩, ⟨128, "DU/1992/314"⟩, ⟨128, "DU/1994/509"⟩, ⟨128, "DU/1996/34"⟩, ⟨128, "DU/1997/153"⟩, ⟨128, "DU/1997/590"⟩, ⟨135, "DU/1993/60"⟩, ⟨135, "DU/1996/459"⟩, ⟨135, "DU/1996/687"⟩, ⟨135, "DU/1997/153"⟩, ⟨135, "DU/1990/506"⟩, ⟨136, "DU/1991/422"⟩, ⟨136, "DU/1995/684"⟩, ⟨136, "DU/1997/502"⟩, ⟨139, "DU/1993/250"⟩, ⟨139, "DU/1994/96"⟩, ⟨140, "DU/1995/474"⟩, ⟨140, "DU/1996/687"⟩, ⟨140, "DU/1997/153"⟩, ⟨140, "DU/1997/591"⟩, ⟨141, "DU/1995/682"⟩, ⟨154, "DU/1997/153"⟩, ⟨154, "DU/1997/468"⟩, ⟨179, "DU/1949/174"⟩, ⟨179, "DU/1950/409"⟩, ⟨179, "DU/1956/92"⟩, ⟨179, "DU/1962/151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_661
