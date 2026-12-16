import PlLaw.Ext

/-! DU/2019/1775: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1775
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1775" => .obowiazujacy
  | "DU/2019/1843" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1486" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2020/265" => .uchylony
  | "DU/2020/285" => .obowiazujacy
  | "DU/2020/443" => .uchylony
  | "DU/2020/537" => .uchylony
  | "DU/2020/805" => .uchylony
  | "DU/2020/984" => .uchylony
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2021/576" => .uchylony
  | "DU/2021/670" => .uchylony
  | "DU/2021/794" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/1775"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2020/1486"⟩, ⟨2, "DU/2021/615"⟩, ⟨4, "DU/2020/1486"⟩, ⟨5, "DU/2021/615"⟩, ⟨13, "DU/2020/1486"⟩, ⟨13, "DU/1995/439"⟩, ⟨15, "DU/1995/439"⟩, ⟨16, "DU/1995/439"⟩, ⟨29, "DU/1995/439"⟩, ⟨32, "DU/1995/439"⟩, ⟨34, "DU/1995/439"⟩, ⟨53, "DU/2005/565"⟩, ⟨87, "DU/1995/439"⟩, ⟨162, "DU/1995/439"⟩, ⟨176, "DU/2019/1728"⟩, ⟨176, "DU/2020/1486"⟩, ⟨180, "DU/2019/1728"⟩, ⟨198, "DU/2020/1086"⟩, ⟨218, "DU/2002/1679"⟩, ⟨229, "DU/2002/1674"⟩, ⟨240, "DU/2021/353"⟩, ⟨240, "DU/2021/794"⟩, ⟨240, "DU/1998/1118"⟩, ⟨261, "DU/1982/214"⟩, ⟨262, "DU/2002/1679"⟩, ⟨263, "DU/2020/285"⟩, ⟨263, "DU/2021/464"⟩, ⟨263, "DU/2008/1505"⟩, ⟨275, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2020/443"⟩, ⟨50, "DU/2021/576"⟩, ⟨50, "DU/2004/1800"⟩, ⟨52, "DU/2004/1800"⟩, ⟨53, "DU/2021/670"⟩, ⟨198, "DU/2019/1843"⟩, ⟨198, "DU/2004/177"⟩, ⟨218, "DU/2020/2207"⟩, ⟨229, "DU/2020/984"⟩, ⟨240, "DU/2021/291"⟩, ⟨261, "DU/2020/537"⟩, ⟨263, "DU/2020/265"⟩, ⟨275, "DU/2020/805"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1775
