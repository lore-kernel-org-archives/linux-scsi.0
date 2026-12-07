Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623540;
	b=Emlmy1xQKyTr2IYYVQ+xBAl8LDeNuba8XmCpWXO15yxbOqwfibkv9Vc/CP0WJFstal6k
	 FGJvyXIEQ9hJ1neR6WWciktwZKcxXAhG6to6YKQiJNbdmHPsgrKUspbOtBs+FRbMz74jS
	 +QLEQqrQkRFlE4Zyn+XP1H8q5NZkUzC4LkRtvs6Jh+EBi5dnnbu0XyYtn4oGga05b4To+
	 AJt1CJlwec4sbKSZbmpBeqSm1Enj3Wx+ftKiR3aQNSvH8Jr+jtLNGEnNij0jeQr1b8IUr
	 nylF2ePGGHsOKGj0QbQRlH7ZTe9RTYMWX4Wi/b+NNl/rUKIxDWH4S351p6JQPrvMfYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623540;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HcPgiRzA0Ey0p4MVJ7AxMgln5UnXc9xVkDli7T96F0I=;
	b=zmxzMtnT/2VJvYbJpehOVu4pbIZgrW/o6Xp7JVz9Z77h0cIwOWBjWWb6NImfnSPRMuC3
	 1At/7WK6/RZAN03INzvbicHXIZzcxCG6VP3ZBgO2z4Jo3gjyg0vgUFzQdCC0EGXoqfRsB
	 xk2EyXA/xJbtrlh13yCOOnJ0k4QJhnxXyqgAmzaomm9d4PucHi0feoTAV/lq3maftHYAk
	 HYA7AVVtKtIRkFlvcuCjtpk80qtf726FpDMqJnk4qHkUstFTGYeqc2ELVOmKXiI+j2k//
	 G7S+bXUGPVnJgDsgkaX5ZR7JI2e+n37dLf9Qhi9mG0qLVujtuOA0J/RApAJdYI8XM3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNGHLLJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A4B9606A33A;
	Mon,  7 Dec 2026 06:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNGHLLJ7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796623540;
	b=dS75/UGrePyegG+s/ct1YKVKY+SSMyJJTrx5dVckf25iuT2zq00v1vP65YF9plLetKDJ
	 cKVQb9Q+eY+2ae/zcr/zA03GvLP9iq0oXWZmtBbn9+LoPi1+Y2u5ZPihHduEA/DEb9zWV
	 tuWjAGZJ0V+SXqNufULResHM/nxtfLaUP2Px9pvMNJfMmk5b8i0dLOOFxYKWc4pZ5vCCS
	 lIor1u+SC+GEwPIxhScYrCAwvskP1tPfmocCwURR3tRD6sbQCjCErtnkCIn78OYWkTgZp
	 TOjqNfIV9OgUteE39r/GiCiFwAe9C+dkz4ycN4Ice1BUx4ECYxgOErd1/X9qmp+sZbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796623540;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HcPgiRzA0Ey0p4MVJ7AxMgln5UnXc9xVkDli7T96F0I=;
	b=KWlcvYpl5g065g2dEYjDNJe0tushsVw1NGldzfblpFG6NPC8JMA1cyrWLpCmL7V5Nj9b
	 tI2oHwS5nIeprOHvHWPqF98oBS2/fDzumrNQTwm8UHoZM2Wr5CQc9CcdVRO8v+vDu1Fa/
	 kCdiYxWVPNwp7NmxzjfCFTjS5KW/t11UXqb8faH3sloSXRzdFo+Go+mqyEhBRbB7FK2dK
	 lyv5GQzdMEqRIRYrK/oIIcqJFvy4QkbnEuxBe89nVsUIh0fH7/DdbqzR54XWHwwYqPLnz
	 vUZfrXrsN97eVzfAZK7myMHzVmpnjktkkFEqQJyG1SO8aRXe/QZLxYTpl8UVJYPQ9nA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BFE471F00A10;
	Mon,  7 Dec 2026 06:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623540;
	bh=HcPgiRzA0Ey0p4MVJ7AxMgln5UnXc9xVkDli7T96F0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=TNGHLLJ7Tojd+yOALqYNe1m1crrLVWUlWkuWqk0/IUY/APqTOnYqNWNOMvzVVC2Mr
	 SyGA3UWABNFBQnjSpy+hABgAznlTX8KQsOd+Gigc307Eh12vRb30wLP1Iv+Ijc8D1P
	 yDH1cHfQbeED/4D1NL4IyhHlp8p6Qe0K82BxzyHB5Pz+78JYTcGa/FZlFISgupa8hD
	 ZLJ0PTf09A6K5OIm/8bxndvJyUCBIIw/fSOFy4ZpsN07GeRIPGrtHaVNZmOSaBE5+6
	 4A7Urqjk1yBN/HzvZWKdzdAOSUjTlNsnxWdmrBtd2ZGwtdMn86Qj+tgE7HAn7O0RPl
	 iKGZ/TlYCjXwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A06B50AE8;
	Mon,  7 Dec 2026 06:05:39 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, martin.petersen@oracle.com, 
 James.Bottomley@HansenPartnership.com
Cc: chu.stanley@gmail.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, louisalexis.eyraud@collabora.com, 
 linux-scsi@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] scsi: ufs: mediatek: skip PA_TXHSADAPTTYPE on
 pre-UniPro-1.8 hosts
Date: Mon, 07 Dec 2026 06:05:38 +0000
Message-Id: <20261207060537.91526-2-iasnezhkov@gmail.com>
In-Reply-To: <20261207060537.91526-1-iasnezhkov@gmail.com>
References: <20261207060537.91526-1-iasnezhkov@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796623537; l=2770;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=/EdMT2JGbQWFZ++TXECMO1irnEUlcnlx3HTpJI8RChU=;
 b=CihXqZMc+DNMkpQRP+QAon/NX5lLnElwhv40F8IHg5UmeG13SdDr6MYwKHSQn+tvN5qNRN/0Q
 AlxdCZ51LLFBYjeX0c+ja0rBvJL+pNJqqUBAVqpq42OyYe+3wkGgzN2
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

ufs_mtk_pre_pwr_change() calls ufshcd_dme_configure_adapt() on every
power mode change, which writes PA_TXHSADAPTTYPE (0x15d4) even when
passing PA_NO_ADAPT. PA_TXHSADAPTTYPE was introduced in UniPro 1.8, and
ufs_mtk_get_controller_version() sets host->hw_ver.major = 3 only when
PA_LOCALVERINFO >= UFS_UNIPRO_VER_1_8 (leaving older hosts at major = 2).

On pre-UniPro-1.8 MediaTek hosts such as MT6789 (UFS 2.2, HS-G3 rate B),
the DME write fails on every gear change with
"dme-set: attr-id 0x15d4 val 0x3 failed 0 retries". While mainline
ufshcd_change_power_mode() ignores the PRE_CHANGE return value after
commit d3eba21c7170 ("scsi: ufs: core: Introduce a new ufshcd vops
negotiate_pwr_mode()"), older stable kernels still discard the
negotiated parameters on PRE_CHANGE failure, and mainline still emits
spurious DME-SET errors on every power-mode transition.

Return early from ufs_mtk_pre_pwr_change() when host->hw_ver.major < 3
so pre-UniPro-1.8 hosts do not write PA_TXHSADAPTTYPE, and simplify the
remaining major >= 3 branch.

Fixes: 7212d624f863 ("scsi: ufs: host: mediatek: Fix PWM mode switch issue")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
Changes since v3:
- Rebased onto linux-next (no code changes).

Changes since v2:
- Collected Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Corrected Fixes tag from e1e25d1b8996 to 7212d624f863.
- Updated commit description for mainline post-d3eba21c7170 behavior.
- Found on hardware and drafted with an AI coding assistant.

 drivers/ufs/host/ufs-mediatek.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 338a1cc..4ba071e 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -1486,21 +1486,18 @@ static int ufs_mtk_pre_pwr_change(struct ufs_hba *hba,
 		return ret;
 	}
 
+	if (host->hw_ver.major < 3)
+		return ret;
+
 	if (dev_req_params->pwr_rx == FAST_MODE ||
 	    dev_req_params->pwr_rx == FASTAUTO_MODE) {
-		if (host->hw_ver.major >= 3) {
-			ret = ufshcd_dme_configure_adapt(hba,
-						   dev_req_params->gear_tx,
-						   PA_INITIAL_ADAPT);
-		} else {
-			ret = ufshcd_dme_configure_adapt(hba,
-				   dev_req_params->gear_tx,
-				   PA_NO_ADAPT);
-		}
+		ret = ufshcd_dme_configure_adapt(hba,
+						 dev_req_params->gear_tx,
+						 PA_INITIAL_ADAPT);
 	} else {
 		ret = ufshcd_dme_configure_adapt(hba,
-			   dev_req_params->gear_tx,
-			   PA_NO_ADAPT);
+						 dev_req_params->gear_tx,
+						 PA_NO_ADAPT);
 	}
 
 	return ret;
-- 
2.54.0 (Apple Git-157)



