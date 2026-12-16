import PlLaw.Ext

/-! DU/2005/202: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_202
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1610" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1087" => .obowiazujacy
  | "DU/2020/110" => .uchylony
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1792" => .uchylony
  | "DU/2020/1850" => .uchylony
  | "DU/2020/276" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/346" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/729" => .uchylony
  | "DU/2020/782" => .obowiazujacy
  | "DU/2020/797" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/1610"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/202"⟩, ⟨1, "DU/2020/284"⟩, ⟨2, "DU/2020/1517"⟩, ⟨4, "DU/2020/284"⟩, ⟨5, "DU/2020/1517"⟩, ⟨19, "DU/2020/284"⟩, ⟨19, "DU/2020/568"⟩, ⟨19, "DU/2020/695"⟩, ⟨19, "DU/2020/1087"⟩, ⟨19, "DU/2020/1517"⟩, ⟨19, "DU/1997/602"⟩, ⟨24, "DU/1997/602"⟩, ⟨55, "DU/2020/875"⟩, ⟨55, "DU/1997/602"⟩, ⟨55, "DU/2013/21"⟩, ⟨81, "DU/1997/602"⟩, ⟨93, "DU/2013/21"⟩, ⟨101, "DU/2013/21"⟩, ⟨108, "DU/2020/1423"⟩, ⟨108, "DU/1997/926"⟩, ⟨117, "DU/2020/1378"⟩, ⟨117, "DU/2020/1565"⟩, ⟨117, "DU/2001/627"⟩, ⟨131, "DU/2009/666"⟩, ⟨132, "DU/2013/21"⟩, ⟨135, "DU/1997/602"⟩, ⟨136, "DU/1997/602"⟩, ⟨136, "DU/2007/859"⟩, ⟨156, "DU/1997/602"⟩, ⟨157, "DU/1997/602"⟩, ⟨171, "DU/1997/602"⟩, ⟨184, "DU/1997/602"⟩, ⟨185, "DU/2013/21"⟩, ⟨186, "DU/2013/21"⟩, ⟨204, "DU/1997/926"⟩, ⟨206, "DU/2013/21"⟩, ⟨213, "DU/2020/568"⟩, ⟨213, "DU/2020/695"⟩, ⟨213, "DU/2020/1517"⟩, ⟨213, "DU/2005/565"⟩, ⟨219, "DU/2013/21"⟩, ⟨221, "DU/1997/602"⟩, ⟨233, "DU/2013/21"⟩, ⟨244, "DU/2013/21"⟩, ⟨251, "DU/2013/21"⟩, ⟨268, "DU/2020/284"⟩, ⟨268, "DU/2020/782"⟩, ⟨268, "DU/2020/1086"⟩, ⟨268, "DU/1989/163"⟩, ⟨269, "DU/2001/627"⟩, ⟨282, "DU/2013/21"⟩, ⟨318, "DU/2020/956"⟩, ⟨318, "DU/2020/1423"⟩, ⟨318, "DU/2001/1148"⟩, ⟨329, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2020/110"⟩, ⟨55, "DU/2020/797"⟩, ⟨108, "DU/2020/1325"⟩, ⟨117, "DU/2020/1219"⟩, ⟨131, "DU/2020/1850"⟩, ⟨136, "DU/2020/1792"⟩, ⟨213, "DU/2020/346"⟩, ⟨268, "DU/2020/276"⟩, ⟨318, "DU/2020/729"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_202
