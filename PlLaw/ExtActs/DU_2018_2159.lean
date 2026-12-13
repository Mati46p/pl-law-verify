import PlLaw.Ext

/-! DU/2018/2159: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2159
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2015/1767" => .obowiazujacy
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/1150" => .uchylony
  | "DU/2017/2157" => .uchylony
  | "DU/2017/2175" => .obowiazujacy
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1291" => .obowiazujacy
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2126" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨24, "DU/1992/86"⟩, ⟨47, "DU/2017/2175"⟩, ⟨47, "DU/2018/650"⟩, ⟨47, "DU/2018/1291"⟩, ⟨47, "DU/2018/1629"⟩, ⟨47, "DU/2018/2126"⟩, ⟨47, "DU/1998/930"⟩, ⟨51, "DU/2000/959"⟩, ⟨54, "DU/2015/1767"⟩, ⟨54, "DU/2016/1311"⟩, ⟨54, "DU/2016/1933"⟩, ⟨54, "DU/2017/2201"⟩, ⟨55, "DU/2016/2260"⟩, ⟨55, "DU/2018/1669"⟩, ⟨56, "DU/2017/2175"⟩, ⟨78, "DU/2018/317"⟩, ⟨78, "DU/2018/1356"⟩, ⟨79, "DU/2018/317"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1509"⟩, ⟨24, "DU/2018/1036"⟩, ⟨47, "DU/2017/2157"⟩, ⟨51, "DU/2017/1150"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2159
