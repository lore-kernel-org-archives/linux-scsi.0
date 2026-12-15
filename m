Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308051;
	b=AyT2tc9H86ejBTYOBrIpHvk3jR8SPfrq+HwOEdrSz1+cA8yHdEt7wo4tVIXhrxqj8qG4
	 u6KruncWpDCzigH9FDuZdadzCYIkJvjPozXNAhaDUSWfXbjxrmIQjrcvNBRKUk25ZhGiX
	 3Xsf9/9PNnqY3+/fWclTgDYvPcs294S7nLQa4Jddje9C8T9hznhJ3DP6vlPVJ//eWI/fX
	 6QWVWpl0y0NGyWTAP1ElzeVMkMTNXordtohKHGU+pNRaR3bkUtGysoNZu8bnqd1g/b/NY
	 YeHBOcd1RoUs4PV9ZxfJo6uahQfxzQfaS6vQZZAsP+PUnXoBJVyjbK3lJED8RTtnlOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2RgZvrDRrh/HcgGtv9Vy2e3M0F/8r7RauMQXoa26VPo=;
	b=n5tINpp05lcAhsdtVpbd++7CS7Kw7twvsR9qFnz7A+FJtoDwRmk+/y2P3VklugSJObNz
	 gX4tPMyd05395EShHjviq8Dr3NBmMTUR2SuNYHbFgGEKMmqPTXRKc+y2oZsbxdMcjAk7G
	 McfUqRt78Bw7/83eaauok1jyLQhb98UV1SW/ljunwAudt4SXaRkGsgzx6BaHdm3xP8y3f
	 4JwCY2wtM6/1aejN4TMS55xY/c5gClGKB3cS1XFTofsxb/wqBZQJ7gujyXyLRvA7BFjJg
	 d/Q/B1qAC1jShyY0wsMvs8HZWcFBvDVdjTV4y7/TWwbCET4oW7vbJtIya8Drh0qXXqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2HSnJvl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF36606A324;
	Tue, 15 Dec 2026 04:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2HSnJvl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FCB1F01566;
	Tue, 15 Dec 2026 04:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308050;
	bh=2RgZvrDRrh/HcgGtv9Vy2e3M0F/8r7RauMQXoa26VPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D2HSnJvluzb6P4rF6A3XZEvk//vyT7OJ6Azlgr0sIOl87eY8xZGGRPcikjpkhmmDN
	 p5f4EgThOAPSjR8c3cJcyTavEKRD33tFjXlAYHALVh2BdGEg/NOt5+Fgm5l/8peWE1
	 x6K8MiWoSH3JwOYwqN/31vPu/4c5dDOXdKZxzMKpA+bY1zv7yuKMZcJKiKm+GhvunQ
	 jgA9GDrwDFAtVvKKed19YlkJjeYZ+XjsvaPA9Q5KwGsnniDbVn9mFzkoatAbXR8+2k
	 PQQ/miEWLVYbdCYL2lSuzBgDWsNuh7cRKH7F8z3DSqUdSTyWiU72hGGc89jCnIzp8G
	 Z0qiz1oPtXgUw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: peter.wang@mediatek.com,
	stanley.chu@mediatek.com,
	James.Bottomley@HansenPartnership.com,
	"Martin K. Petersen" <mkp@kernel.org>,
	Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	louisalexis.eyraud@collabora.com,
	linux-scsi@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] scsi: ufs: mediatek: pre-UniPro-1.8 adapt and clock scaling fixes
Date: Mon, 14 Dec 2026 23:13:50 -0500
Message-ID: <179730176523.1442515.10431805620374420417.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130103406.96018-1-iasnezhkov@gmail.com>
References: <20261130103406.96018-1-iasnezhkov@gmail.com>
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

On Mon, 30 Nov 2026 10:34:06 +0000, Ilia Snezhkov wrote:

> This series fixes three bugs in the MediaTek UFS host driver:
> 
> 1. Skip ufshcd_dme_configure_adapt() when host->hw_ver.major < 3 so
>    pre-UniPro-1.8 hosts do not fail DME-SET on PA_TXHSADAPTTYPE (0x15d4)
>    on every power-mode change.
> 2. Allow _ufs_mtk_clk_scale() to switch ufs_sel when the optional
>    ufs_fde clock is absent, matching ufs_mtk_is_clk_scale_ready() and
>    removing the need for dummy identical ufs_fde_min_src/ufs_fde_max_src
>    DT entries.
> 3. Round clki->max_freq and clki->min_freq with clk_round_rate() during
>    ufs_mtk_init_clocks() so PLL-derived clocks whose rounded rate
>    differs from the nominal DT frequency can scale back up in
>    ufshcd_devfreq_target().
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/3] scsi: ufs: mediatek: skip PA_TXHSADAPTTYPE on pre-UniPro-1.8 hosts
      https://git.kernel.org/mkp/scsi/c/9a1067d18319
[2/3] scsi: ufs: mediatek: allow clock scaling when ufs_fde is absent
      https://git.kernel.org/mkp/scsi/c/0f1689a9631c

-- 
Martin K. Petersen
