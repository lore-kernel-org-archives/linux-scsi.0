Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034853;
	b=EjbuLw84MT10kDWlNCTG+Lt7Dt8JkZ2RtCcJtdYBOhIprtpQk9kVW0nRYlu7fm+V1TWB
	 nK5VjBDCLaqbeT6s0n7E8ElqPYCIA0BpQizP8dlIdt+hz26pVTPQoCsuRKAmArJ4pSK2n
	 seChz8KoJZHWRDpDah7JF25s7jQgidTDK5GJNsBHdtpxLelZJ5SeTXJuyhDkQMgy8HHzw
	 Yb30ZOMZthZxjivl3VMdVVMoX/NFlw9WHsZHsQ/5HK1R4Gs85rJi60M22maM6rkkjJg4J
	 IgaFMs5dj/+ePwu+l985vqnCXAeL248Zo2/B5yZzk89Tsp35undMKKA2F1J/yYUctJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034853;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yQHF9aSO2cWqbL9eNbYMYfUgD3U4PxjnuCQ5lkXwbmA=;
	b=HnGucGbkK8hvJLi2e5NCTLbgy6NeiVgzyikI5KRRI8iI/XSwny//N5t89io7tMt6CMHS
	 +KCpM3xATpCrC7VhKNpCogRtzs/TAL3HzCd5YalyIdNTKk11YHpsnGpbARHhVyFem13P+
	 rtDNDQAWpe8w16zau6aN6ee+zpX65XUOrjVeP+eVONBF2pc+YBc6eVRRv59rhG+1HL3uJ
	 JvGJXB7gP/4ymjSV4X6Z37XxMCYf57YRX5UxuCYcqst3yNM7ku2PrvVgtnS+75WXXuDlE
	 j5vxU+X3AZXuBxtmANLtiyKIkxaLMGBVjncT2yg3p5qnVkN6Z4Lq5sohr3Ish3Ih88g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoK4vf9z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45FB606A31C;
	Mon, 30 Nov 2026 10:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PoK4vf9z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796034853;
	b=hEmEDpdv9+Mcl5MIQFi4XVLTL+gagd5Bg1SA2ZyWLUBoFnY0ClB9AogqR4UggAO38EJE
	 brKEiB2R/qi/nxU9FBGqbLjI1eYqUfbdoMBeeIJbnBAUN+OddmXQFq+3j8owW0SAIu2md
	 ABsjlHI+9jiEiYKLhvEkgnSIMDOIqpglsgm65wd51ETywXC1v8lOy898535kDXYYM+NX1
	 C9TV94qognh4hzwcS3bcyzCaXZHam772PlCFA8pSDS31yq8r6RJOEOYVh4CCALRdaPZ+T
	 +CWRW7439I101Ays26OzU9mctmD03mmYcyhwHayufZ2etg1taRJ7nxHa3ErTT4viyNA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796034853;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yQHF9aSO2cWqbL9eNbYMYfUgD3U4PxjnuCQ5lkXwbmA=;
	b=fU/ro11fKcU34KXRaFBL4L47rqu7JgntTssGpBab2ihlZGybjOJkMmiwy7G4bWUiC73G
	 Roydn4OZwljFYtmJlksYgnde8+ahCxSvNXAIAHRcJJAqwp5zgFFVrrDz8n0o5u5iIg4Mp
	 Ofh2mhdezebesNCot3GvGmk7Vq3B9XwuBLha7W1+1gQwUsDWwI4haTvx32DS1lAL4EJt9
	 tq7oR6tN9pLXD/AWoiynXHKiZTB3dtv8uvtVNL1225FU/L3pQTX7LoK433JnQmZ8xHKl9
	 Vl6hTxV56Va3yM6lgXLn5qaLThC0TT6Whpj4xzjAZRvJUZggrr9XgZ8ZcmUSYv0jJVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEB1A1F000C1;
	Mon, 30 Nov 2026 10:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034852;
	bh=yQHF9aSO2cWqbL9eNbYMYfUgD3U4PxjnuCQ5lkXwbmA=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=PoK4vf9zr8OuVS2OOFFpvQt3wnni8C0q91jWkvk0mlpsPHkMtOLDRQN/Lk1zZMVm9
	 kelDiOXU45+f1EHGsFm3UGXV5piKUmFK2s3hoV+70QWVj6xa9iKvpdNhyU76eY3UUI
	 30uA1CgeKD6dMzPIXw6TnlHXhg3uVxzHyE1KamRdNlw3sJ75AQ+/ao32habdT+jm6E
	 o+yivT3Az2oyoHpkwN6RHwVMSQ03UiujPq++ALY5PDCAcdFnu3MchcSAxKMOjek4oF
	 JUvsOKC+cwqO2wPGmXuDkeESvvxpoSfHdkyTCgmVDLeZYDZZ0I19c/+2MP0StKrNOe
	 cVu1PARll6Rpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C85E4E7B7;
	Mon, 30 Nov 2026 10:34:09 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, stanley.chu@mediatek.com, 
 martin.petersen@oracle.com, James.Bottomley@HansenPartnership.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 louisalexis.eyraud@collabora.com, linux-scsi@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] scsi: ufs: mediatek: pre-UniPro-1.8 adapt and clock
 scaling fixes
Date: Mon, 30 Nov 2026 10:34:06 +0000
Message-Id: <20261130103406.96018-1-iasnezhkov@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796034847; l=1927;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=ZkBAt5q5ex9IGJC+LxkH3lBMR0o2mFaQwwGuOFoeYFo=;
 b=89dF2EaSVkXfirfNh7t5QyLhmFOgcR0sUUcxdxPKDV6nh61KSnKDW+2bF3O5TgMHu78NImPpG
 2LX9MQxky0KDxIvJxlfr0PQzsNVS46+R74QbruYAY8fp2uc50PS6P1g
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com

This series fixes three bugs in the MediaTek UFS host driver:

1. Skip ufshcd_dme_configure_adapt() when host->hw_ver.major < 3 so
   pre-UniPro-1.8 hosts do not fail DME-SET on PA_TXHSADAPTTYPE (0x15d4)
   on every power-mode change.
2. Allow _ufs_mtk_clk_scale() to switch ufs_sel when the optional
   ufs_fde clock is absent, matching ufs_mtk_is_clk_scale_ready() and
   removing the need for dummy identical ufs_fde_min_src/ufs_fde_max_src
   DT entries.
3. Round clki->max_freq and clki->min_freq with clk_round_rate() during
   ufs_mtk_init_clocks() so PLL-derived clocks whose rounded rate
   differs from the nominal DT frequency can scale back up in
   ufshcd_devfreq_target().

Changes since v2:
- Patch 1: carried Reviewed-by from Peter Wang.
- Patch 2: rewrote the commit message per Peter Wang's review (dropped
  the MT6789 DT example and explained that making ufs_fde optional lets
  platforms omit dummy identical ufs_fde_min_src/ufs_fde_max_src DT
  entries).
- Patch 3: carried Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Patch 1: corrected Fixes tag to 7212d624f863 and clarified mainline
  behavior after d3eba21c7170 vs older stable kernels.
- Patch 3: use IS_ERR_OR_NULL(clki->clk) and cast max_rounded to u64
  before comparing with U32_MAX to avoid 32-bit -Wtype-limits warnings.
- Moved AI assistant disclosure out of commit logs (below --- and in
  this cover letter).

Found on hardware and drafted with an AI coding assistant.

Ilia Snezhkov (3):
  scsi: ufs: mediatek: skip PA_TXHSADAPTTYPE on pre-UniPro-1.8 hosts
  scsi: ufs: mediatek: allow clock scaling when ufs_fde is absent
  scsi: ufs: mediatek: round scalable clock bounds to clk_round_rate()

 drivers/ufs/host/ufs-mediatek.c | 58 +++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 13 deletions(-)

-- 
2.54.0 (Apple Git-157)



