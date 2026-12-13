import PlLaw.Ext

/-! DU/1994/163: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_163
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/33" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/197" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/343" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1991/1" => .uchylony
  | "DU/1991/194" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/314" => .uchylony
  | "DU/1992/361" => .uchylony
  | "DU/1992/498" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/602" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/3" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1974/141"⟩, ⟨57, "DU/1982/19"⟩, ⟨57, "DU/1982/187"⟩, ⟨57, "DU/1982/214"⟩, ⟨57, "DU/1983/33"⟩, ⟨57, "DU/1988/132"⟩, ⟨57, "DU/1989/192"⟩, ⟨57, "DU/1990/197"⟩, ⟨57, "DU/1990/206"⟩, ⟨57, "DU/1990/423"⟩, ⟨57, "DU/1991/425"⟩, ⟨57, "DU/1992/252"⟩, ⟨57, "DU/1992/254"⟩, ⟨57, "DU/1992/451"⟩, ⟨57, "DU/1993/602"⟩, ⟨60, "DU/1992/254"⟩, ⟨60, "DU/1994/3"⟩, ⟨61, "DU/1991/234"⟩, ⟨66, "DU/1991/464"⟩, ⟨66, "DU/1992/254"⟩, ⟨66, "DU/1994/3"⟩, ⟨67, "DU/1992/85"⟩, ⟨67, "DU/1993/127"⟩, ⟨79, "DU/1993/646"⟩, ⟨79, "DU/1991/350"⟩, ⟨85, "DU/1992/86"⟩, ⟨91, "DU/1991/350"⟩, ⟨91, "DU/1992/85"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨57, "DU/1989/24"⟩, ⟨57, "DU/1991/450"⟩, ⟨60, "DU/1990/385"⟩, ⟨60, "DU/1992/314"⟩, ⟨66, "DU/1991/194"⟩, ⟨66, "DU/1985/170"⟩, ⟨67, "DU/1991/1"⟩, ⟨67, "DU/1992/361"⟩, ⟨67, "DU/1992/498"⟩, ⟨79, "DU/1993/416"⟩, ⟨85, "DU/1993/482"⟩, ⟨85, "DU/1994/2"⟩, ⟨91, "DU/1990/343"⟩, ⟨91, "DU/1986/192"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_163
