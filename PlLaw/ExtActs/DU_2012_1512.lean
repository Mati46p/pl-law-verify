import PlLaw.Ext

/-! DU/2012/1512: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1512
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1995/724" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/563" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2007/271" => .uchylony
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2017/2138" => .uchylony
  | "DU/2018/1616" => .obowiazujacy
  | "DU/2018/432" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/810" => .obowiazujacy
  | "DU/2019/1292" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/568" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1845" => .uchylony
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/424" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/55" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2012/1512"⟩, ⟨1, "DU/2020/425"⟩, ⟨1, "DU/2020/695"⟩, ⟨2, "DU/2020/875"⟩, ⟨4, "DU/2020/425"⟩, ⟨4, "DU/2020/695"⟩, ⟨5, "DU/2020/875"⟩, ⟨105, "DU/1960/168"⟩, ⟨159, "DU/2020/288"⟩, ⟨159, "DU/2003/1300"⟩, ⟨304, "DU/1960/168"⟩, ⟨685, "DU/1960/168"⟩, ⟨715, "DU/1960/168"⟩, ⟨738, "DU/2020/471"⟩, ⟨738, "DU/2020/1378"⟩, ⟨738, "DU/2004/880"⟩, ⟨792, "DU/2003/1300"⟩, ⟨871, "DU/1960/168"⟩, ⟨1117, "DU/1960/168"⟩, ⟨1212, "DU/2003/1300"⟩, ⟨1436, "DU/2019/1495"⟩, ⟨1436, "DU/2020/424"⟩, ⟨1436, "DU/2020/1086"⟩, ⟨1436, "DU/2018/646"⟩, ⟨1449, "DU/2020/1423"⟩, ⟨1449, "DU/2020/2122"⟩, ⟨1449, "DU/2020/2123"⟩, ⟨1449, "DU/1997/926"⟩, ⟨1497, "DU/2020/2112"⟩, ⟨1497, "DU/2008/1570"⟩, ⟨1513, "DU/2018/810"⟩, ⟨1513, "DU/2018/1616"⟩, ⟨1518, "DU/2001/811"⟩, ⟨1518, "DU/2002/253"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/568"⟩, ⟨159, "DU/2018/432"⟩, ⟨738, "DU/2020/55"⟩, ⟨1436, "DU/2019/1292"⟩, ⟨1449, "DU/2020/1325"⟩, ⟨1497, "DU/2020/1845"⟩, ⟨1513, "DU/2017/2138"⟩, ⟨1513, "DU/2004/94"⟩, ⟨1518, "DU/2001/563"⟩, ⟨1518, "DU/1995/724"⟩, ⟨1519, "DU/1995/724"⟩, ⟨1520, "DU/1995/724"⟩, ⟨1524, "DU/2007/271"⟩, ⟨1524, "DU/2003/1299"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1512
