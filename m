Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463125;
	b=sJv6S+e9TaS9rPmMgYs1+FtnMumLdWLnBPCBouPkfk0n5mX9YoqfpFsY1O1gYI2e6E23
	 PO9ysrROHynOh3BX1QdQXzcZdqqUYbe8YwuYzuaftX/ifbthMzJFNMfsgn1KN8a8NY/Z/
	 gMF1E+eOidGpQT1Q0qjjb/h/Z+KAbGArW7lS32LABVWMXxAx0AH5vudQjQx5VHWN6o7yc
	 NzXhadkWRgyHFDGmgQn4ezuMC2B68zKrL6hYMMnkKiF3eT/d6Yf8gpKBctZ70EKHyoLWu
	 vJyS+o9/9Ku6B7YZpxPJ6sr0f7/BA41LYZNRz6zPW6L7gJjjJEB2gjqxoDhYaT1O8+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463125;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=9E8hlj6nr5w//qAbUSi9LGSD4f6bxJktN1d0NbYSitY=;
	b=v8aUL9wrBLn8020r/cr7/5I+XAsJOBP6wsgwyRdmYSMZMkqaiCaJn3OvB+D7GfnITcvO
	 S0YeUb2SY45UaLermMoZz9jWtJbNrzLW7fX3L4Hn0PE/JZedEqKlgOG8eB3NGD2g+H9Ao
	 sB7dUkTZDt9T6NhkBkX0ZLedG37kjaQfkgwW3+Yl1TWFinwNktfNeBuA5rJ3x99tjpPgl
	 +UY8LgEU9KEVEIzfo8Pdqpcbx3CfH8OCFgFDjgrXkQBx9dWVPvrKwjOfXpCKSigTyebwd
	 VNhxAxehoAyczKfV83+4p8T+/8rDTSzfAHSIha/tZ1i9VEm5CY/EHkgBH9c1pWUShYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=V4XPVLeo;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BB8606A31F;
	Mon, 28 Dec 2026 13:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=V4XPVLeo
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jyc5F73ryz4yjjL;
	Mon, 28 Dec 2026 21:05:21 +0800 (CST)
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jyc4z6fVsz5B1KS;
	Mon, 28 Dec 2026 21:05:07 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798463107;
	bh=JA7ZyfPgxvDj+bCLdE6gQyIQx3DfgDXPR9n4CBZsQJ8=;
	h=Date:From:To:Cc:Subject;
	b=V4XPVLeog7R+RCbjqdnzCMp9Lf3xiYtamvT+t+huPnc0+o+J+l6LuYZh4SNQSF6fl
	 Oc7OmNsHgs2bz9d+EAAWw8uZxs0dBnp/6wKPjeKZXD8sxxKZ56uQ2mt0mBb3niej3P
	 M27QcOBGWIl+Bxx5wmFb9umoos6XxnDMXQjPXBY7vyRwhpcvRBnUFrCelhe3rFoPfi
	 5cBYkiBJtsjoH/EnP1hUzZojeR3dL0juOvuse5EIJTdBc0/gHCQijwxB5ukuBBIxrH
	 03WUjNdHkgRhrZn132iYavfvJsXi1tdvFKKPwldtxg1nQtL1eH0JvzMBcQjH739mVg
	 9aTmCO8FYsUYg==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6BSD5521097975;
	Mon, 28 Dec 2026 21:05:05 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 28 Dec 2026 21:05:08 +0800 (CST)
X-Zmail-TransId: 2afc6b325e84df5-b88d8
X-Mailer: Zmail v1.0
Message-ID: <20261228210508155wR8pSrRUGnlgnJDFVmerO@zte.com.cn>
Date: Mon, 28 Dec 2026 21:05:08 +0800 (CST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <mkp@kernel.org>, <linux-scsi@vger.kernel.org>,
        <target-devel@vger.kernel.org>
Cc: <James.Bottomley@HansenPartnership.com>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIXSBzY3NpOiB0YXJnZXQ6IGNvcmU6IHJlbGVhc2UgdGhlIFJUUEkgd2hlbiBlbmFibGluZyBhIFRQRyBmYWlscw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BSD5521097975
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Mon, 28 Dec 2026 21:05:22 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B325E91.001/4jyc5F73ryz4yjjL

From: Shao Mingyin <shao.mingyin@zte.com.cn>

target_tpg_enable() allocates or inserts the relative target port
identifier before calling the fabric's ->fabric_enable_tpg().  If that
callback fails, it calls target_tpg_deregister_rtpi() to roll the
allocation back, but that helper only erases the entry when
se_tpg->enabled is set, and the flag is only set after a successful
enable.  The rollback therefore does nothing and the identifier stays in
the tpg_xa array.

For an explicitly assigned RTPI (rtpi_manual), a retry with the same
identifier fails with -EINVAL because the stale entry is still present.
For an automatically allocated RTPI, the identifier stays allocated;
the same enabled check also skips the erase when the TPG is later
destroyed, so the entry is never released.

Erase the entry directly in the failure path, where the TPG owns the
newly registered identifier and is known not to be enabled yet.

Fixes: 3f4b9cb4133a ("scsi: target: core: Add RTPI field to target port")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-next-20261221 (742bc5bf1c12, QEMU/TCG x86_64 guest) with
a test-only kernel hook that fabricates two se_portal_group objects whose
fabric_enable_tpg() returns -EINVAL: one with a manually assigned RTPI 42
and one with an automatically allocated RTPI.  After each failed
target_tpg_enable(), the hook checks whether the identifier is still in
tpg_xa:

                            unpatched              patched
  manual RTPI 42 in tpg_xa  present                absent
  auto RTPI 1 in tpg_xa     present                absent

The fabric callback is stubbed in-kernel; no real fabric was exercised.

 drivers/target/target_core_tpg.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_tpg.c b/drivers/target/target_core_tpg.c
index e615e5e30427..99b19a9a63d3 100644
--- a/drivers/target/target_core_tpg.c
+++ b/drivers/target/target_core_tpg.c
@@ -488,7 +488,11 @@ int target_tpg_enable(struct se_portal_group *se_tpg)
 
 	ret = se_tpg->se_tpg_tfo->fabric_enable_tpg(se_tpg, true);
 	if (ret) {
-		target_tpg_deregister_rtpi(se_tpg);
+		/*
+		 * se_tpg->enabled is still false here, so the guard in
+		 * target_tpg_deregister_rtpi() would skip the erase.
+		 */
+		xa_erase(&tpg_xa, se_tpg->tpg_rtpi);
 		return ret;
 	}
 

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0
