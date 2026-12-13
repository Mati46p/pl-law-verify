import PlLaw.Ext

/-! DU/1992/254: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_254
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/436" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1960/64" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1970/35" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1973/89" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/319" => .uchylony
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/139" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1983/33" => .obowiazujacy
  | "DU/1983/68" => .uchylony
  | "DU/1984/149" => .uchylony
  | "DU/1984/270" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1985/173" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/197" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/385" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/540" => .obowiazujacy
  | "DU/1991/194" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/453" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1991/79" => .uchylony
  | "DU/1992/16" => .uchylony
  | "DU/1992/31" => .uchylony
  | "DU/1992/84" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨43, "DU/1990/198"⟩, ⟨43, "DU/1990/206"⟩, ⟨43, "DU/1992/84"⟩, ⟨43, "DU/1991/75"⟩, ⟨43, "DU/1992/85"⟩, ⟨43, "DU/1974/117"⟩, ⟨50, "DU/1985/85"⟩, ⟨50, "DU/1989/190"⟩, ⟨50, "DU/1990/206"⟩, ⟨50, "DU/1990/540"⟩, ⟨51, "DU/1989/192"⟩, ⟨52, "DU/1989/178"⟩, ⟨52, "DU/1989/192"⟩, ⟨53, "DU/1992/174"⟩, ⟨55, "DU/1985/85"⟩, ⟨55, "DU/1989/190"⟩, ⟨55, "DU/1990/198"⟩, ⟨55, "DU/1990/206"⟩, ⟨55, "DU/1990/540"⟩, ⟨56, "DU/1982/19"⟩, ⟨56, "DU/1982/187"⟩, ⟨56, "DU/1982/214"⟩, ⟨56, "DU/1983/33"⟩, ⟨56, "DU/1988/132"⟩, ⟨56, "DU/1989/192"⟩, ⟨56, "DU/1990/197"⟩, ⟨56, "DU/1990/206"⟩, ⟨56, "DU/1990/423"⟩, ⟨56, "DU/1991/425"⟩, ⟨56, "DU/1992/252"⟩, ⟨57, "DU/1982/214"⟩, ⟨57, "DU/1984/187"⟩, ⟨57, "DU/1988/132"⟩, ⟨57, "DU/1989/178"⟩, ⟨57, "DU/1990/121"⟩, ⟨57, "DU/1991/234"⟩, ⟨57, "DU/1991/400"⟩, ⟨57, "DU/1991/425"⟩, ⟨58, "DU/1991/464"⟩, ⟨59, "DU/1990/179"⟩, ⟨59, "DU/1991/461"⟩, ⟨60, "DU/1991/461"⟩, ⟨62, "DU/1990/462"⟩, ⟨63, "DU/1991/400"⟩, ⟨63, "DU/1992/86"⟩, ⟨64, "DU/1991/444"⟩, ⟨64, "DU/1992/85"⟩, ⟨66, "DU/1991/425"⟩, ⟨66, "DU/1992/113"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨43, "DU/1991/79"⟩, ⟨43, "DU/1983/68"⟩, ⟨43, "DU/1991/450"⟩, ⟨43, "DU/1985/173"⟩, ⟨50, "DU/1983/210"⟩, ⟨50, "DU/1985/181"⟩, ⟨50, "DU/1959/70"⟩, ⟨51, "DU/1984/149"⟩, ⟨51, "DU/1991/422"⟩, ⟨51, "DU/1991/453"⟩, ⟨51, "DU/1959/436"⟩, ⟨52, "DU/1970/35"⟩, ⟨52, "DU/1973/89"⟩, ⟨52, "DU/1974/319"⟩, ⟨52, "DU/1960/64"⟩, ⟨53, "DU/1992/16"⟩, ⟨53, "DU/1967/220"⟩, ⟨54, "DU/1992/31"⟩, ⟨54, "DU/1970/134"⟩, ⟨55, "DU/1983/139"⟩, ⟨55, "DU/1984/270"⟩, ⟨55, "DU/1991/422"⟩, ⟨55, "DU/1972/341"⟩, ⟨56, "DU/1989/24"⟩, ⟨56, "DU/1991/450"⟩, ⟨57, "DU/1989/24"⟩, ⟨58, "DU/1991/194"⟩, ⟨58, "DU/1985/170"⟩, ⟨59, "DU/1991/422"⟩, ⟨60, "DU/1990/180"⟩, ⟨60, "DU/1991/422"⟩, ⟨61, "DU/1990/385"⟩, ⟨62, "DU/1991/422"⟩, ⟨65, "DU/1991/492"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_254
