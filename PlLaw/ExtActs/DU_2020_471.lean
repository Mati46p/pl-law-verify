import PlLaw.Ext

/-! DU/2020/471: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_471
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2017/1161" => .uchylony
  | "DU/2017/2176" => .uchylony
  | "DU/2018/1345" => .uchylony
  | "DU/2018/1380" => .uchylony
  | "DU/2018/1474" => .uchylony
  | "DU/2018/1496" => .uchylony
  | "DU/2019/1000" => .uchylony
  | "DU/2019/1011" => .uchylony
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1372" => .uchylony
  | "DU/2019/1437" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1593" => .obowiazujacy
  | "DU/2019/1716" => .obowiazujacy
  | "DU/2019/1751" => .obowiazujacy
  | "DU/2019/1805" => .uchylony
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2294" => .obowiazujacy
  | "DU/2019/2410" => .uchylony
  | "DU/2019/284" => .uchylony
  | "DU/2019/630" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/755" => .uchylony
  | "DU/2019/933" => .uchylony
  | "DU/2020/213" => .uchylony
  | "DU/2020/215" => .uchylony
  | "DU/2020/219" => .uchylony
  | "DU/2020/283" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/293" => .uchylony
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/424" => .obowiazujacy
  | "DU/2020/470" => .uchylony
  | "DU/2020/55" => .uchylony
  | "DU/2020/65" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/414"⟩, ⟨146, "DU/1985/60"⟩, ⟨153, "DU/2019/1518"⟩, ⟨153, "DU/2019/1593"⟩, ⟨153, "DU/1991/351"⟩, ⟨175, "DU/1995/78"⟩, ⟨178, "DU/1997/348"⟩, ⟨190, "DU/2020/284"⟩, ⟨190, "DU/1997/741"⟩, ⟨191, "DU/2019/1495"⟩, ⟨191, "DU/2020/284"⟩, ⟨191, "DU/2001/747"⟩, ⟨197, "DU/2019/730"⟩, ⟨197, "DU/2001/906"⟩, ⟨200, "DU/2003/717"⟩, ⟨207, "DU/2019/1716"⟩, ⟨207, "DU/2003/721"⟩, ⟨211, "DU/2004/880"⟩, ⟨214, "DU/2004/881"⟩, ⟨226, "DU/2006/1354"⟩, ⟨227, "DU/2019/1495"⟩, ⟨227, "DU/2019/1556"⟩, ⟨227, "DU/2019/1751"⟩, ⟨227, "DU/2019/2294"⟩, ⟨227, "DU/2020/424"⟩, ⟨227, "DU/2006/1635"⟩, ⟨231, "DU/2020/284"⟩, ⟨231, "DU/2020/322"⟩, ⟨231, "DU/2008/1227"⟩, ⟨234, "DU/2009/340"⟩, ⟨235, "DU/2010/675"⟩, ⟨236, "DU/2010/963"⟩, ⟨240, "DU/2014/40"⟩, ⟨241, "DU/2014/1200"⟩, ⟨243, "DU/2019/630"⟩, ⟨244, "DU/2019/1589"⟩, ⟨244, "DU/2019/2020"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1186"⟩, ⟨146, "DU/2020/470"⟩, ⟨153, "DU/2019/1372"⟩, ⟨175, "DU/2017/1161"⟩, ⟨178, "DU/2019/755"⟩, ⟨190, "DU/2020/65"⟩, ⟨191, "DU/2019/1437"⟩, ⟨197, "DU/2018/1345"⟩, ⟨200, "DU/2020/293"⟩, ⟨207, "DU/2018/1474"⟩, ⟨211, "DU/2020/55"⟩, ⟨214, "DU/2020/215"⟩, ⟨226, "DU/2019/1011"⟩, ⟨227, "DU/2019/1000"⟩, ⟨231, "DU/2020/283"⟩, ⟨234, "DU/2018/1380"⟩, ⟨235, "DU/2019/2410"⟩, ⟨236, "DU/2019/933"⟩, ⟨237, "DU/2019/1805"⟩, ⟨237, "DU/2011/1377"⟩, ⟨240, "DU/2017/2176"⟩, ⟨241, "DU/2020/213"⟩, ⟨242, "DU/2020/219"⟩, ⟨242, "DU/2018/1496"⟩, ⟨243, "DU/2019/284"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_471
