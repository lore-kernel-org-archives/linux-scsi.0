Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388634;
	b=Q3W3VHfR7tv219OTTQayhPlj2DDtXUI6RKxDjQNS5zXs1Q82qVyDdxqiX1urJlGAgqDs
	 3aFlUFqrkDy4AcIDuw2ci+uyroef7rdane1quhm8Fpp6QX2r11/UJzO1t8SkKYR8lpLKr
	 uZAPOJyjx563c21BHAm1JQ0CVAdl2PxQQ0qcOMs4uYmUsYgKLK9JUbt/j4lSrioMf45gi
	 icIYSPx8rkjJaocIccxiLaiqGHDSTJYX2JqON+6yIhaPR6Pq8kE489KsYAa544GDj66oL
	 t4qC7Vp7K3dHh+hIlScshDmAIbxjREcbpDjfQJHC6ipxFXiwF6ObmVDdUPYQ5ueMtqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=Yt+ADLTSUu0F6TYRErJ0Edrm2Rm+Lv9r3KXe2lgB+kk=;
	b=qr5/AaxtAlycADACRBGSwPltfneu0aOK5/wo6rDoW4Sq/GX5rwDgv31FVQnovdIvg4f1
	 gqi7QbAFwmiKYQFdK9h49rzPxzDsiGZg1rfJ1OjMptE35TeOqyPwgZXgvTAiW/PVmkoL0
	 NMGzLIOIzDwOYl8g1YvRai34x+yKn+zKltXv0tsG0qj3kxfDx7qygkg4zFNw6hy/q6TK1
	 ee6a5nQ9dzCV8boP5B9Pvoi88+9D28N3T3t/fZYuy2BaErE65OjCB+4B0W418axjsQOhC
	 gCDXjKy8QFa+r4Sk9dmVuI02+FC9t/sZDPKjbBbFsIg0EvSJ/26b57vRIoRTOgn5LSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=26mjw+Kc;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF83E606A68B;
	Wed, 16 Dec 2026 02:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF83E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=26mjw+Kc
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpyjm4Lcxz8XrrX;
	Wed, 16 Dec 2026 10:37:00 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797388620;
	bh=xq06v74txxQb2XkcIJNQ3JJYlFObCVV7KduLsQCsrm0=;
	h=Date:From:To:Cc:Subject;
	b=26mjw+KcMv9Zlc0ocFqdPGDHGqyuBeLaj+3QI/nL7LyKAIuVj4BnNsXLzaPNoz3GH
	 7SW5xYQ4aXOekfYO8SOzVZt9f5ExstaVFGY39QqajB18aFZLkXyYxy4FG454KjEYMR
	 /jeXufWnPtGwFBUDcVAXEJhC/W7xt9ux7PdH2+KXaqEV8CVDAZwButLOREKNtgydMf
	 5trxAQzvgTlW3BCiAkzjVxzDjJCRCqpwuNEgnBy6WsWTnKfv/sHPnFc7N+hJznL+Wk
	 iHrKHPKrN+gPvF6Nt7GJRDZ0TNXgo8jeuxaJ/4g+r37gqk2BYG5fajbzs9Y2uFbv0F
	 ZzPzYVFxQcA2Q==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BG2atoX018002;
	Wed, 16 Dec 2026 10:36:55 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 16 Dec 2026 10:36:56 +0800 (CST)
X-Zmail-TransId: 2afa6b21f94829b-8c953
X-Mailer: Zmail v1.0
Message-ID: <20261216103656639DbgxGoBV9aa0O5wlMQtOB@zte.com.cn>
Date: Wed, 16 Dec 2026 10:36:56 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIXSBzY3NpOiB0YXJnZXQ6IGNvbmZpZ2ZzOiBVc2UgRVJSX0NBU1QoKSBpbiB0YXJnZXRfZmFicmljX21ha2VfbnAoKQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BG2atoX018002
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 16 Dec 2026 10:37:00 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B21F94C.000/4jpyjm4Lcxz8XrrX

From: Shao Mingyin <shao.mingyin@zte.com.cn>

target_fabric_make_np() propagates the error from the fabric callback with
ERR_PTR(PTR_ERR(se_tpg_np)).  Use ERR_CAST() instead, as the other error
paths in this file already do.

Commit 219eb1b6e204 ("scsi: target: configfs: Preserve the error from
fabric_make_np()") introduced the open-coded cast, which triggers this
coccinelle warning:

  drivers/target/target_core_fabric_configfs.c:483:9-16:
  WARNING: ERR_CAST can be used with se_tpg_np

No functional change.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261215171353.i7gDvy4l-lkp@intel.com/
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
 drivers/target/target_core_fabric_configfs.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_fabric_configfs.c b/drivers/target/target_core_fabric_configfs.c
index 5bd2a042aac91..316e6d6a454d5 100644
--- a/drivers/target/target_core_fabric_configfs.c
+++ b/drivers/target/target_core_fabric_configfs.c
@@ -480,7 +480,7 @@ static struct config_group *target_fabric_make_np(
 
 	se_tpg_np = tf->tf_ops->fabric_make_np(se_tpg, group, name);
 	if (IS_ERR(se_tpg_np))
-		return ERR_PTR(PTR_ERR(se_tpg_np));
+		return ERR_CAST(se_tpg_np);
 	if (!se_tpg_np)
 		return ERR_PTR(-EINVAL);
 
-- 
2.27.0
