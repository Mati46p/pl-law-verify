import PlLaw.Ext

/-! DU/1985/49: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_49
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1954/160" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2017/2111" => .obowiazujacy
  | "DU/2018/1914" => .obowiazujacy
  | "DU/2018/2227" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2022/1816" => .obowiazujacy
  | "DU/2022/546" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1090" => .uchylony
  | "DU/2023/1230" => .uchylony
  | "DU/2023/1284" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1448" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/1939" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2110" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/338" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/909" => .obowiazujacy
  | "DU/2024/236" => .uchylony
  | "DU/2024/248" => .uchylony
  | "DU/2024/266" => .uchylony
  | "DU/2024/273" => .uchylony
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1985/49"⟩, ⟨1, "DU/2023/1688"⟩, ⟨27, "DU/2018/2227"⟩, ⟨31, "DU/2022/1816"⟩, ⟨31, "DU/2011/322"⟩, ⟨34, "DU/2023/1939"⟩, ⟨34, "DU/2005/1485"⟩, ⟨35, "DU/2005/1485"⟩, ⟨37, "DU/2017/2111"⟩, ⟨40, "DU/2005/1485"⟩, ⟨41, "DU/2022/546"⟩, ⟨41, "DU/2001/811"⟩, ⟨45, "DU/1997/348"⟩, ⟨57, "DU/2023/909"⟩, ⟨57, "DU/2023/1938"⟩, ⟨57, "DU/2008/1570"⟩, ⟨86, "DU/2006/1592"⟩, ⟨111, "DU/1964/93"⟩, ⟨129, "DU/2002/1112"⟩, ⟨135, "DU/2023/803"⟩, ⟨135, "DU/1960/168"⟩, ⟨146, "DU/2022/1722"⟩, ⟨146, "DU/2024/96"⟩, ⟨146, "DU/1993/34"⟩, ⟨147, "DU/2018/1914"⟩, ⟨147, "DU/1984/24"⟩, ⟨156, "DU/2006/1225"⟩, ⟨184, "DU/1974/141"⟩, ⟨186, "DU/1960/168"⟩, ⟨191, "DU/1960/168"⟩, ⟨215, "DU/2006/1592"⟩, ⟨217, "DU/1997/679"⟩, ⟨228, "DU/2018/646"⟩, ⟨273, "DU/2022/655"⟩, ⟨276, "DU/2022/655"⟩, ⟨290, "DU/1960/168"⟩, ⟨341, "DU/2011/322"⟩, ⟨365, "DU/2023/2760"⟩, ⟨365, "DU/2011/322"⟩, ⟨365, "DU/1966/151"⟩, ⟨373, "DU/2018/646"⟩, ⟨395, "DU/2001/811"⟩, ⟨407, "DU/2023/1429"⟩, ⟨407, "DU/2023/1672"⟩, ⟨407, "DU/1998/887"⟩, ⟨409, "DU/1960/168"⟩, ⟨410, "DU/2018/646"⟩, ⟨418, "DU/2023/1963"⟩, ⟨418, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/338"⟩, ⟨45, "DU/2024/266"⟩, ⟨57, "DU/2023/1284"⟩, ⟨86, "DU/2024/273"⟩, ⟨129, "DU/2023/2110"⟩, ⟨135, "DU/2023/775"⟩, ⟨156, "DU/2023/1448"⟩, ⟨184, "DU/2023/1465"⟩, ⟨217, "DU/2023/1090"⟩, ⟨228, "DU/2024/236"⟩, ⟨273, "DU/2024/248"⟩, ⟨365, "DU/2023/2505"⟩, ⟨407, "DU/2023/1230"⟩, ⟨407, "DU/2023/1941"⟩, ⟨418, "DU/2022/1124"⟩, ⟨423, "DU/1954/160"⟩, ⟨423, "DU/1975/91"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_49
