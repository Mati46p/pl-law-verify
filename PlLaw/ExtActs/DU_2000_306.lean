import PlLaw.Ext

/-! DU/2000/306: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_306
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1991/80" => .uchylony
  | "DU/1993/1" => .uchylony
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/195" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/396" => .obowiazujacy
  | "DU/1994/471" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/474" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | "DU/1995/791" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/405" => .uchylony
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1065" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/847" => .uchylony
  | "DU/1999/1044" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1981/101"⟩, ⟨12, "DU/1982/214"⟩, ⟨12, "DU/1987/123"⟩, ⟨12, "DU/1989/178"⟩, ⟨12, "DU/1991/443"⟩, ⟨12, "DU/1995/701"⟩, ⟨12, "DU/1996/350"⟩, ⟨12, "DU/1996/496"⟩, ⟨12, "DU/1998/1016"⟩, ⟨12, "DU/1998/1065"⟩, ⟨12, "DU/1999/1255"⟩, ⟨12, "DU/2000/69"⟩, ⟨81, "DU/1995/426"⟩, ⟨81, "DU/1996/189"⟩, ⟨81, "DU/1996/496"⟩, ⟨81, "DU/1996/703"⟩, ⟨81, "DU/1997/349"⟩, ⟨81, "DU/1997/770"⟩, ⟨81, "DU/1997/940"⟩, ⟨81, "DU/1998/756"⟩, ⟨82, "DU/1991/329"⟩, ⟨82, "DU/1991/444"⟩, ⟨82, "DU/1991/464"⟩, ⟨82, "DU/1993/82"⟩, ⟨82, "DU/1993/280"⟩, ⟨82, "DU/1994/3"⟩, ⟨82, "DU/1994/547"⟩, ⟨82, "DU/1995/791"⟩, ⟨82, "DU/1996/496"⟩, ⟨82, "DU/1996/561"⟩, ⟨82, "DU/1996/775"⟩, ⟨82, "DU/1997/272"⟩, ⟨82, "DU/1997/769"⟩, ⟨82, "DU/1997/777"⟩, ⟨82, "DU/1981/122"⟩, ⟨83, "DU/1996/261"⟩, ⟨83, "DU/1996/496"⟩, ⟨83, "DU/1996/622"⟩, ⟨83, "DU/1997/43"⟩, ⟨83, "DU/1997/679"⟩, ⟨83, "DU/1997/686"⟩, ⟨83, "DU/1997/734"⟩, ⟨83, "DU/1997/775"⟩, ⟨83, "DU/1998/1126"⟩, ⟨83, "DU/1990/95"⟩, ⟨87, "DU/1990/253"⟩, ⟨87, "DU/1997/43"⟩, ⟨87, "DU/1998/1118"⟩, ⟨87, "DU/2000/136"⟩, ⟨90, "DU/1994/396"⟩, ⟨90, "DU/1995/601"⟩, ⟨91, "DU/1996/561"⟩, ⟨91, "DU/1996/775"⟩, ⟨91, "DU/1997/184"⟩, ⟨91, "DU/1997/603"⟩, ⟨91, "DU/1997/673"⟩, ⟨91, "DU/1997/770"⟩, ⟨91, "DU/1997/926"⟩, ⟨91, "DU/1998/668"⟩, ⟨91, "DU/1999/400"⟩, ⟨91, "DU/2000/180"⟩, ⟨94, "DU/1997/679"⟩, ⟨94, "DU/1998/715"⟩, ⟨94, "DU/1998/1126"⟩, ⟨97, "DU/1998/576"⟩, ⟨97, "DU/1998/1060"⟩, ⟨97, "DU/1998/1126"⟩, ⟨97, "DU/2000/136"⟩, ⟨100, "DU/1998/578"⟩, ⟨100, "DU/2000/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/1985/98"⟩, ⟨12, "DU/1985/262"⟩, ⟨12, "DU/1993/1"⟩, ⟨12, "DU/1995/163"⟩, ⟨12, "DU/1996/402"⟩, ⟨12, "DU/1996/647"⟩, ⟨12, "DU/1997/469"⟩, ⟨12, "DU/1997/883"⟩, ⟨81, "DU/1991/512"⟩, ⟨81, "DU/1994/1"⟩, ⟨81, "DU/1996/43"⟩, ⟨81, "DU/1997/153"⟩, ⟨81, "DU/1997/751"⟩, ⟨82, "DU/1991/80"⟩, ⟨82, "DU/1994/368"⟩, ⟨82, "DU/1995/2"⟩, ⟨82, "DU/1995/474"⟩, ⟨82, "DU/1996/405"⟩, ⟨82, "DU/1997/675"⟩, ⟨83, "DU/1996/74"⟩, ⟨83, "DU/1998/1014"⟩, ⟨87, "DU/1990/124"⟩, ⟨87, "DU/1994/471"⟩, ⟨87, "DU/1997/153"⟩, ⟨90, "DU/1994/195"⟩, ⟨90, "DU/1998/847"⟩, ⟨90, "DU/1999/1044"⟩, ⟨91, "DU/1997/945"⟩, ⟨91, "DU/1999/1178"⟩, ⟨94, "DU/1999/483"⟩, ⟨97, "DU/1998/1014"⟩, ⟨100, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_306
