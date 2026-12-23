import PlLaw.Ext

/-! DU/2024/1871: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1871
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1087" => .uchylony
  | "DU/2023/1110" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1690" => .uchylony
  | "DU/2023/1729" => .uchylony
  | "DU/2023/2098" => .uchylony
  | "DU/2023/2780" => .uchylony
  | "DU/2023/615" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1121" => .uchylony
  | "DU/2024/1175" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1248" => .obowiazujacy
  | "DU/2024/1443" => .uchylony
  | "DU/2024/145" => .uchylony
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1530" => .uchylony
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1571" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1585" => .obowiazujacy
  | "DU/2024/1615" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1674" => .obowiazujacy
  | "DU/2024/1684" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1756" => .obowiazujacy
  | "DU/2024/184" => .uchylony
  | "DU/2024/1869" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/248" => .uchylony
  | "DU/2024/323" => .uchylony
  | "DU/2024/325" => .uchylony
  | "DU/2024/475" => .uchylony
  | "DU/2024/61" => .uchylony
  | "DU/2024/742" => .obowiazujacy
  | "DU/2024/812" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/90" => .uchylony
  | "DU/2024/915" => .uchylony
  | "DU/2024/986" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2024/878"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/1974/141"⟩, ⟨9, "DU/1982/19"⟩, ⟨15, "DU/1990/179"⟩, ⟨20, "DU/1990/462"⟩, ⟨24, "DU/2024/1243"⟩, ⟨24, "DU/2024/1674"⟩, ⟨24, "DU/1991/24"⟩, ⟨29, "DU/2024/1473"⟩, ⟨29, "DU/2024/1717"⟩, ⟨29, "DU/1991/400"⟩, ⟨33, "DU/2024/1243"⟩, ⟨33, "DU/2024/1562"⟩, ⟨33, "DU/1994/214"⟩, ⟨34, "DU/1997/1080"⟩, ⟨35, "DU/1999/636"⟩, ⟨36, "DU/2024/1222"⟩, ⟨36, "DU/2024/1562"⟩, ⟨36, "DU/2024/1684"⟩, ⟨36, "DU/2002/676"⟩, ⟨39, "DU/2003/844"⟩, ⟨42, "DU/2003/1608"⟩, ⟨43, "DU/2024/858"⟩, ⟨43, "DU/2024/1615"⟩, ⟨43, "DU/2003/2255"⟩, ⟨48, "DU/2024/742"⟩, ⟨48, "DU/2024/858"⟩, ⟨48, "DU/2024/863"⟩, ⟨48, "DU/2024/1089"⟩, ⟨48, "DU/2024/1572"⟩, ⟨51, "DU/2024/1222"⟩, ⟨51, "DU/2006/708"⟩, ⟨54, "DU/2006/710"⟩, ⟨57, "DU/2024/1089"⟩, ⟨57, "DU/2024/1635"⟩, ⟨57, "DU/2006/1121"⟩, ⟨58, "DU/2010/523"⟩, ⟨71, "DU/2010/1700"⟩, ⟨72, "DU/2016/1947"⟩, ⟨77, "DU/2024/1222"⟩, ⟨77, "DU/2018/138"⟩, ⟨81, "DU/2018/729"⟩, ⟨89, "DU/2024/1222"⟩, ⟨89, "DU/2018/646"⟩, ⟨92, "DU/2018/1668"⟩, ⟨93, "DU/2024/834"⟩, ⟨93, "DU/2024/1089"⟩, ⟨93, "DU/2024/1222"⟩, ⟨93, "DU/2024/1248"⟩, ⟨93, "DU/2024/1585"⟩, ⟨93, "DU/2022/655"⟩, ⟨113, "DU/2024/1572"⟩, ⟨113, "DU/2024/1717"⟩, ⟨113, "DU/2024/1756"⟩, ⟨113, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1465"⟩, ⟨9, "DU/2024/986"⟩, ⟨15, "DU/2024/145"⟩, ⟨20, "DU/2024/915"⟩, ⟨24, "DU/2024/90"⟩, ⟨29, "DU/2024/1443"⟩, ⟨33, "DU/2024/1121"⟩, ⟨34, "DU/2023/1690"⟩, ⟨35, "DU/2023/2780"⟩, ⟨36, "DU/2024/812"⟩, ⟨39, "DU/2024/61"⟩, ⟨42, "DU/2023/1110"⟩, ⟨43, "DU/2024/323"⟩, ⟨48, "DU/2024/475"⟩, ⟨48, "DU/2004/1001"⟩, ⟨51, "DU/2024/184"⟩, ⟨54, "DU/2023/2098"⟩, ⟨57, "DU/2023/1087"⟩, ⟨58, "DU/2024/1869"⟩, ⟨71, "DU/2024/1175"⟩, ⟨72, "DU/2023/615"⟩, ⟨77, "DU/2024/325"⟩, ⟨81, "DU/2023/1729"⟩, ⟨89, "DU/2024/236"⟩, ⟨92, "DU/2024/1571"⟩, ⟨93, "DU/2024/248"⟩, ⟨113, "DU/2024/1530"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1871
