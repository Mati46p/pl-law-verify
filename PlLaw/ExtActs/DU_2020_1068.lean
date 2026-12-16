import PlLaw.Ext

/-! DU/2020/1068: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1068
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2019/1205" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1068" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/1842" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/1100" => .uchylony
  | "DU/2021/1133" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1773" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1907" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/266" => .uchylony
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/423" => .uchylony
  | "DU/2021/432" => .obowiazujacy
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/794" => .obowiazujacy
  | "DU/2021/877" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/1068"⟩, ⟨0, "DU/2021/1162"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2020/1068"⟩, ⟨3, "DU/2021/1162"⟩, ⟨6, "DU/2020/374"⟩, ⟨10, "DU/2021/1162"⟩, ⟨10, "DU/2021/1621"⟩, ⟨12, "DU/2021/432"⟩, ⟨12, "DU/2021/619"⟩, ⟨12, "DU/2021/1621"⟩, ⟨12, "DU/2021/1834"⟩, ⟨12, "DU/2021/1981"⟩, ⟨12, "DU/1998/887"⟩, ⟨15, "DU/2021/1535"⟩, ⟨15, "DU/2021/1621"⟩, ⟨15, "DU/2021/1292"⟩, ⟨15, "DU/2021/1559"⟩, ⟨15, "DU/2021/1773"⟩, ⟨15, "DU/2021/1834"⟩, ⟨15, "DU/2021/1981"⟩, ⟨15, "DU/1998/887"⟩, ⟨15, "DU/2004/2135"⟩, ⟨17, "DU/2004/2135"⟩, ⟨50, "DU/2021/1814"⟩, ⟨50, "DU/2011/1175"⟩, ⟨57, "DU/2021/1981"⟩, ⟨57, "DU/2021/2052"⟩, ⟨57, "DU/1964/296"⟩, ⟨57, "DU/1998/887"⟩, ⟨60, "DU/2021/1621"⟩, ⟨60, "DU/2021/1834"⟩, ⟨60, "DU/2002/1673"⟩, ⟨62, "DU/1998/887"⟩, ⟨70, "DU/2020/568"⟩, ⟨78, "DU/1998/887"⟩, ⟨79, "DU/2021/1621"⟩, ⟨79, "DU/2021/1834"⟩, ⟨79, "DU/1999/636"⟩, ⟨80, "DU/2021/353"⟩, ⟨80, "DU/2021/794"⟩, ⟨80, "DU/2021/1621"⟩, ⟨80, "DU/2021/1981"⟩, ⟨80, "DU/1998/1118"⟩, ⟨83, "DU/2021/1162"⟩, ⟨83, "DU/2021/1981"⟩, ⟨83, "DU/2003/2255"⟩, ⟨84, "DU/2003/2255"⟩, ⟨85, "DU/2003/2255"⟩, ⟨86, "DU/2021/1162"⟩, ⟨86, "DU/2021/1981"⟩, ⟨86, "DU/2007/1378"⟩, ⟨87, "DU/2007/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2020/1842"⟩, ⟨10, "DU/2021/1100"⟩, ⟨10, "DU/2004/1001"⟩, ⟨12, "DU/2021/423"⟩, ⟨15, "DU/2021/266"⟩, ⟨15, "DU/2021/1285"⟩, ⟨16, "DU/2004/1001"⟩, ⟨20, "DU/2004/1001"⟩, ⟨22, "DU/2004/1001"⟩, ⟨29, "DU/2004/1001"⟩, ⟨30, "DU/2004/1001"⟩, ⟨42, "DU/2004/1001"⟩, ⟨50, "DU/2021/1907"⟩, ⟨57, "DU/2021/1805"⟩, ⟨60, "DU/2019/1205"⟩, ⟨60, "DU/2004/1001"⟩, ⟨79, "DU/2021/1133"⟩, ⟨80, "DU/2021/291"⟩, ⟨81, "DU/2004/1001"⟩, ⟨83, "DU/2020/111"⟩, ⟨86, "DU/2021/877"⟩, ⟨91, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1068
