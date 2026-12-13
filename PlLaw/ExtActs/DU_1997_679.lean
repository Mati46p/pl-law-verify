import PlLaw.Ext

/-! DU/1997/679: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_679
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/241" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1992/274" => .uchylony
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/25" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/355" => .uchylony
  | "DU/1994/421" => .uchylony
  | "DU/1994/48" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/593" => .obowiazujacy
  | "DU/1994/70" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/368" => .uchylony
  | "DU/1995/406" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/601" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/367" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/471" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/1974/141"⟩, ⟨36, "DU/1960/168"⟩, ⟨82, "DU/1996/367"⟩, ⟨82, "DU/1997/471"⟩, ⟨82, "DU/1997/604"⟩, ⟨83, "DU/1996/367"⟩, ⟨83, "DU/1997/471"⟩, ⟨83, "DU/1997/604"⟩, ⟨87, "DU/1996/367"⟩, ⟨87, "DU/1997/557"⟩, ⟨87, "DU/1997/604"⟩, ⟨88, "DU/1996/261"⟩, ⟨88, "DU/1996/496"⟩, ⟨88, "DU/1996/622"⟩, ⟨88, "DU/1997/43"⟩, ⟨88, "DU/1990/95"⟩, ⟨89, "DU/1992/428"⟩, ⟨89, "DU/1995/601"⟩, ⟨89, "DU/1996/262"⟩, ⟨89, "DU/1996/496"⟩, ⟨89, "DU/1997/255"⟩, ⟨90, "DU/1994/593"⟩, ⟨90, "DU/1997/604"⟩, ⟨91, "DU/1995/515"⟩, ⟨91, "DU/1997/471"⟩, ⟨92, "DU/1996/350"⟩, ⟨92, "DU/1996/638"⟩, ⟨92, "DU/1997/604"⟩, ⟨98, "DU/1997/43"⟩, ⟨106, "DU/1996/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨82, "DU/1994/48"⟩, ⟨82, "DU/1995/163"⟩, ⟨82, "DU/1984/241"⟩, ⟨83, "DU/1994/25"⟩, ⟨83, "DU/1994/355"⟩, ⟨83, "DU/1994/421"⟩, ⟨83, "DU/1994/509"⟩, ⟨83, "DU/1995/163"⟩, ⟨83, "DU/1995/406"⟩, ⟨83, "DU/1985/137"⟩, ⟨87, "DU/1994/70"⟩, ⟨87, "DU/1994/509"⟩, ⟨87, "DU/1995/163"⟩, ⟨87, "DU/1985/138"⟩, ⟨88, "DU/1996/74"⟩, ⟨89, "DU/1994/344"⟩, ⟨89, "DU/1997/153"⟩, ⟨90, "DU/1995/368"⟩, ⟨91, "DU/1995/368"⟩, ⟨92, "DU/1997/153"⟩, ⟨97, "DU/1996/402"⟩, ⟨106, "DU/1992/274"⟩, ⟨106, "DU/1995/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_679
