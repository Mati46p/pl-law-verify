import PlLaw.Ext

/-! DU/1993/82: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_82
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1980/111" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/289" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1988/325" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/176" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/23" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/298" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/253" => .uchylony
  | "DU/1991/329" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/447" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/475" => .obowiazujacy
  | "DU/1991/480" => .uchylony
  | "DU/1991/80" => .uchylony
  | "DU/1992/251" => .uchylony
  | "DU/1992/27" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1992/359" => .uchylony
  | "DU/1992/448" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/29" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨57, "DU/1984/268"⟩, ⟨57, "DU/1989/192"⟩, ⟨57, "DU/1989/443"⟩, ⟨57, "DU/1990/198"⟩, ⟨57, "DU/1991/475"⟩, ⟨57, "DU/1992/86"⟩, ⟨58, "DU/1993/29"⟩, ⟨59, "DU/1991/350"⟩, ⟨59, "DU/1992/86"⟩, ⟨64, "DU/1964/93"⟩, ⟨130, "DU/1964/296"⟩, ⟨142, "DU/1992/78"⟩, ⟨142, "DU/1966/151"⟩, ⟨142, "DU/1964/296"⟩, ⟨188, "DU/1964/93"⟩, ⟨245, "DU/1991/329"⟩, ⟨245, "DU/1991/444"⟩, ⟨245, "DU/1991/464"⟩, ⟨245, "DU/1981/122"⟩, ⟨252, "DU/1991/329"⟩, ⟨252, "DU/1991/444"⟩, ⟨252, "DU/1991/464"⟩, ⟨252, "DU/1981/122"⟩, ⟨255, "DU/1989/10"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨50, "DU/1990/298"⟩, ⟨50, "DU/1991/253"⟩, ⟨50, "DU/1991/480"⟩, ⟨57, "DU/1980/111"⟩, ⟨57, "DU/1982/289"⟩, ⟨57, "DU/1985/50"⟩, ⟨57, "DU/1988/325"⟩, ⟨57, "DU/1989/23"⟩, ⟨57, "DU/1989/176"⟩, ⟨57, "DU/1991/442"⟩, ⟨57, "DU/1992/251"⟩, ⟨58, "DU/1992/359"⟩, ⟨58, "DU/1989/21"⟩, ⟨59, "DU/1991/442"⟩, ⟨59, "DU/1992/341"⟩, ⟨59, "DU/1992/448"⟩, ⟨142, "DU/1991/161"⟩, ⟨190, "DU/1991/155"⟩, ⟨190, "DU/1991/447"⟩, ⟨245, "DU/1991/80"⟩, ⟨252, "DU/1991/80"⟩, ⟨255, "DU/1992/27"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_82
