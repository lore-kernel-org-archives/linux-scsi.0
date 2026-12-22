Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.237.72.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904949;
	b=f+Oz+whFyFujr2MtlMamAS6pHwsF1yEfW798CusM6ZlTnXMP3wUdMpByASUUTqtojwHf
	 IXk81AqJfG3JfokT93qtTKDBdQ1iVuiEUOjnJ59oufqEjQWm+U4LmsuAPHhhhWbZGcFqm
	 UWT7V1BfUUq4V56ktQNSocOEByyRTs9mqjjLbPO4lX56q9/u2U+PfvBPQKJKaDxyoW8Vz
	 D7YOmmCud/xTO+LYMCiWa03IOolgbGurUPqOpyPo+1YbP7eLVubm68Za/7EEUZYnHb2dI
	 FkmKYfbgzs3gfEHaMwi6O2NPDFYnX3YqAZl2LB1DzuHuc5zD5bv+58LzsRNcPyYgqbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904949;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aq987IJKK21teUwDE623BTYMqZOmx1PujCm+Ssk3vmY=;
	b=yb1y90VmEk24X7HyxUZNf/X76mTMpl9sHaKDo4PqO1isCslnKukNsfGKWjVJfY0ZEu7g
	 MMOLY0nvxqpFr0lExrDZUa1YMCH5NUINMvBlZlgX4PzeaJASTas3vUGvEGvJMaPh1rcUz
	 fLJWYgYfdEhBjDaDh8ALBbuZ/uLiIK+t3SwbhKwFxsj+2kzBN5xmnjdH2+ABP3LKhkT0L
	 8IZ8ODWRZ2fDSBjwz+5ahl7cVzwrg/e4Wc+DYdPnlOQpcP6AM8P9bITkIzqcPSzc5woo9
	 FIjGcmvPyImZlJG0hoWQCApR+pTGOlLjUG9lgE6MV1hy5BhQgKWCfofll8BCHXwdgkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=52.237.72.81
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.237.72.81])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CED0B606A31A;
	Tue, 22 Dec 2026 02:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=aq987IJKK21teUwDE623BTYMqZOmx1PujCm+Ssk3vmY=;
	b=G0QOfaSCx1qxpKZt2iJKuWBr4KQTLUjui664/2TCH3kDM6j5ZXUlpyd3o5Q9rf
	4czOUJ8UnsI40vL52zYPjwCexrI3dLVVX9UdLfQMWSHeczASkZdb1kV3KtJjOZLH
	DeuXlJEP7+5TawYa8m5ky+d0vdH8T+VeDoPrLxbYou8BA=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBW3gAa2ilrZKwXAA--.533S2;
	Tue, 22 Dec 2026 10:02:04 +0800 (CST)
From: XinCheng Wang <26031212453@stu.xidian.edu.cn>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
    "Martin K. Petersen" <mkp@kernel.org>
Cc: John Garry <john.garry@linux.dev>,
    Jason Yan <yanaijie@huawei.com>,
    linux-scsi@vger.kernel.org,
    stable@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>,
    Shuo Qin <23159100078@stu.xidian.edu.cn>
Subject: [PATCH v3] scsi: libsas: Bound the host name copy in manufacturer
 information
Message-ID: <179790490708.12556.8714176506819604150@stu.xidian.edu.cn>
Date: Tue, 22 Dec 2026 10:01:47 +0800
X-CM-TRANSID:BrQMCkBW3gAa2ilrZKwXAA--.533S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJFW8ury8tF4xCF45ZryfXrb_yoW5GF17pF
	Z3C39Fga4UJry8GanrWw1xua4rAa18JFyUKFWUGwn5urW8WF97ArWvkF45tF98t3Z2grWU
	AF4vqF98ua15A3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9S14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j
	6r4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r
	4UYxBIdaVFxhVjvjDU0xZFpf9x0JUmLvtUUUUU=
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUPBWspPeI+OQAAsX
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

The SMP REPORT MANUFACTURER INFORMATION response copies eight bytes
from the SCSI host template name. For short names, the fixed-size
copy can read beyond the end of the string, as reported by KASAN.

Use memcpy_and_pad() to limit the copy to the vendor ID field and
fill any unused bytes with spaces. The product ID currently ends in
a NUL and the unused product revision field contains four zero bytes.
Space-pad these fields too, as required for the left-aligned ASCII
fields in this response.

Fixes: b98e66fa0b68 ("[SCSI] libsas: add host SMP processing")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: XinCheng Wang <26031212453@stu.xidian.edu.cn>
---
Changes in v3:
- Martin K. Petersen asked about space padding. Since kzalloc()
  leaves zeros, use memcpy_and_pad() again to bound the vendor ID
  copy and pad it with spaces.
- Apply the same rule to the product ID and revision. Replace the
  product ID's trailing NUL with a space and fill the four unused
  revision bytes with spaces.
- Omit John Garry's Reviewed-by from v2 because the padding on
  the wire has changed.

Changes in v2:
- Use memcpy() with min(strlen(...), SAS_EXPANDER_VENDOR_ID_LEN)
  instead of memcpy_and_pad() since resp_data is already zeroed,
  as suggested by John Garry.

v2: https://lore.kernel.org/linux-scsi/179764674802.5948.15185438668387031531@stu.xidian.edu.cn/
v1: https://lore.kernel.org/linux-scsi/179758374445.5948.6748716032853142323@stu.xidian.edu.cn/

 drivers/scsi/libsas/sas_host_smp.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/libsas/sas_host_smp.c b/drivers/scsi/libsas/sas_host_smp.c
index 2ecb8535634c1558b53772423daaec75fe6ee247..dc87a5938b4bf3e4579778e0945f13e673b4b32d 100644
--- a/drivers/scsi/libsas/sas_host_smp.c
+++ b/drivers/scsi/libsas/sas_host_smp.c
@@ -267,10 +267,11 @@ void sas_smp_host_handler(struct bsg_job *job, struct Scsi_Host *shost)
 
 	case SMP_REPORT_MANUF_INFO:
 		resp_data[2] = SMP_RESP_FUNC_ACC;
-		memcpy(resp_data + 12, shost->hostt->name,
-		       SAS_EXPANDER_VENDOR_ID_LEN);
-		memcpy(resp_data + 20, "libsas virt phy",
+		memcpy_and_pad(resp_data + 12, SAS_EXPANDER_VENDOR_ID_LEN,
+			       shost->hostt->name, strlen(shost->hostt->name), ' ');
+		memcpy(resp_data + 20, "libsas virt phy ",
 		       SAS_EXPANDER_PRODUCT_ID_LEN);
+		memset(resp_data + 36, ' ', SAS_EXPANDER_PRODUCT_REV_LEN);
 		reslen = 64;
 		break;
 
-- 
2.34.1

