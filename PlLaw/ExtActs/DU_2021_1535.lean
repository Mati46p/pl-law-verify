import PlLaw.Ext

/-! DU/2021/1535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/1160" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨50, "DU/1991/24"⟩, ⟨53, "DU/1995/654"⟩, ⟨57, "DU/1996/492"⟩, ⟨68, "DU/1996/561"⟩, ⟨71, "DU/1997/484"⟩, ⟨72, "DU/2001/627"⟩, ⟨76, "DU/2003/873"⟩, ⟨77, "DU/2013/1160"⟩, ⟨78, "DU/2015/1925"⟩, ⟨79, "DU/2016/996"⟩, ⟨81, "DU/2009/1240"⟩, ⟨89, "DU/2017/1909"⟩, ⟨92, "DU/2018/723"⟩, ⟨107, "DU/1997/679"⟩, ⟨109, "DU/2000/306"⟩, ⟨110, "DU/1981/101"⟩, ⟨110, "DU/1982/214"⟩, ⟨112, "DU/1996/492"⟩, ⟨116, "DU/2020/374"⟩, ⟨124, "DU/2020/568"⟩, ⟨128, "DU/2019/2019"⟩, ⟨130, "DU/2020/1086"⟩, ⟨134, "DU/2020/1423"⟩, ⟨154, "DU/2005/1538"⟩, ⟨194, "DU/2017/59"⟩, ⟨213, "DU/1991/24"⟩, ⟨213, "DU/1996/561"⟩, ⟨213, "DU/2001/627"⟩, ⟨213, "DU/2013/1160"⟩, ⟨213, "DU/2016/996"⟩, ⟨213, "DU/2018/723"⟩, ⟨213, "DU/2020/568"⟩, ⟨213, "DU/2020/1086"⟩, ⟨213, "DU/2020/1423"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨73, "DU/2001/804"⟩, ⟨137, "DU/2020/2400"⟩, ⟨162, "DU/2020/2400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1535
