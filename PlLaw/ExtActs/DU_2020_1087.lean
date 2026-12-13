import PlLaw.Ext

/-! DU/2020/1087: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1087
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/12" => .obowiazujacy
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1248" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2140" => .uchylony
  | "DU/2019/2170" => .obowiazujacy
  | "DU/2019/945" => .uchylony
  | "DU/2020/110" => .uchylony
  | "DU/2020/230" => .uchylony
  | "DU/2020/265" => .uchylony
  | "DU/2020/278" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/285" => .obowiazujacy
  | "DU/2020/470" => .uchylony
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/505" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/72" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/471"⟩, ⟨0, "DU/1985/60"⟩, ⟨43, "DU/1994/627"⟩, ⟨57, "DU/2020/284"⟩, ⟨57, "DU/2020/568"⟩, ⟨57, "DU/2020/695"⟩, ⟨57, "DU/1997/602"⟩, ⟨58, "DU/2019/1248"⟩, ⟨58, "DU/2019/1696"⟩, ⟨58, "DU/2019/2170"⟩, ⟨58, "DU/2020/284"⟩, ⟨58, "DU/1997/943"⟩, ⟨61, "DU/2020/875"⟩, ⟨61, "DU/2001/1371"⟩, ⟨76, "DU/2016/781"⟩, ⟨79, "DU/2020/568"⟩, ⟨79, "DU/2020/695"⟩, ⟨79, "DU/2016/1947"⟩, ⟨85, "DU/2018/12"⟩, ⟨85, "DU/2018/1039"⟩, ⟨119, "DU/2019/1043"⟩, ⟨119, "DU/2019/1495"⟩, ⟨119, "DU/1974/141"⟩, ⟨120, "DU/1974/141"⟩, ⟨121, "DU/2020/285"⟩, ⟨121, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/470"⟩, ⟨43, "DU/2020/72"⟩, ⟨43, "DU/2020/278"⟩, ⟨57, "DU/2020/110"⟩, ⟨58, "DU/2019/945"⟩, ⟨61, "DU/2019/2140"⟩, ⟨76, "DU/2020/230"⟩, ⟨79, "DU/2020/505"⟩, ⟨119, "DU/2019/1040"⟩, ⟨121, "DU/2020/265"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1087
