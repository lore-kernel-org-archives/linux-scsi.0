Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444279;
	b=1kEzwL63zk+BFGGqwcTdf22g7jANGj80cK9HtRDlIt48NrJ0fu2knyZSJtqX8m/SwUjg
	 rl3O6gfBTAFzJkGnM2XFIMfN9n1w/7LGHUyn7ZUbSee1gQ6OscR30W8HvAd4QME0kjGul
	 J024iJ/CmOtTZTURGoVT5maWFdnV5nwtKXjeV5Le53do77eGIBS/Vb7AEY5FbkneIw1qd
	 m9iz9lteeul9dgCKC1xS4fXXEkkyV+7Evnv18v7kPC58jHb3JUUpVQO44BtBK04AmAykc
	 jThegUW55HBgqywZaJoW9jjsVJOX2lYanG8HKQA5CIHI0OzKt9A0Ozah5pzQXNwrRZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444279;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=uOnDNlo7T+OxlTHLB+RPEV/1iv5XdqbW3SbeR40D+iU=;
	b=Qg+ja2m6wQJ28pGkOrWWsM3pVj+f6IetJbC6zYQJRnkI3o2PSLoH8CClrNgwrpDCM0a3
	 utwKNpPqbTuphke3aDabMl09UBX+4978879o7FFsMmrKN6KuCEmGmHCKqZ2lgj5ZyKMCp
	 zPXC62ZHfr+jtzL3PYp/LwqhocwyVS3Y3iPHKKux9oPLQnGo4xa5k0VCckwJ4ydbbnoGE
	 Jx1YDtgsxnfkZ2hIPxdfs6UBpBWxh3iu/fECJ4nQjt4eV8mcEuUZajs5ACXk9APXZcFNb
	 gc18I5UqUVZSt+hvQQL9PYfZZ8rSTPbabDMCWu5UuP0z0CFtgRCynnI8+znsWt9ZXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbAQxXJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED73606A31F;
	Mon, 28 Dec 2026 07:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbAQxXJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C326B1F000D9;
	Mon, 28 Dec 2026 07:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798444278;
	bh=uOnDNlo7T+OxlTHLB+RPEV/1iv5XdqbW3SbeR40D+iU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=KbAQxXJZjhCZ8bdtF6kzZ2QRwDO+4o3Lk0k8pHP1QoCAK30MfrnWNWN8Vr8gIfBod
	 4AR4dqes1iziDirV8/OF5I+r8HbmGzFM1272XIQXsNn/iw50v9ZIIGZlGeL2rQ+6la
	 mVOtGZeYPXcj/WGOYODvP3BqzD42FTQlF9P0qMdjP2gugbLICPLfRzX8I+BLiN+xJa
	 DdUTh72L7/oGFC93I2iaevBLWmNHdbhfY30BtAJIUnIrNek+Wn/p6GTHt2LDrIOYAJ
	 lTlpnG95uIlMBd2Ro7awF9NxK6p9QL1mGQtLKzgtXBVA3wgzMOuUR9T/MsgPskxoi0
	 G5TRycN8AJ72w==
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
Subject: Re: [PATCH 01/15] scsi: ufs: dt-bindings: allow multiple
 interrupts
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
 <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
Date: Mon, 28 Dec 2026 08:51:13 +0100
Message-Id: <179844427352.57310.7410286736607132891.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-26 08:18 +0000, André Draszik wrote:
> ufs-common.yaml caps interrupts at maxItems: 1, which rejects UFS 4.0
> controllers that wire dedicated per-queue MCQ completion interrupt lines
> in addition to the main UFSHCI interrupt.
> 
> Relax interrupts in ufs-common.yaml to minItems: 1 and maxItems: 33
> (one main UFSHCI interrupt plus up to 32 MCQ interrupt aggregation group
> lines, matching the 5-bit CQxCFG.IAG field). Add explicit interrupts:
> maxItems: 1 constraints to the existing UFS bindings that relied on
> ufs-common.yaml so their validation remains unchanged.
> 
> Cc: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Cc: Ajay Neeli <ajay.neeli@amd.com>
> Cc: Heiko Stuebner <heiko@sntech.de>
> Cc: Orson Zhai <orsonzhai@gmail.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Chunyan Zhang <zhang.lyra@gmail.com>
> Cc: Jan Kotas <jank@cadence.com>
> Cc: Li Wei <liwei213@huawei.com>
> Cc: Peter Wang <peter.wang@mediatek.com>
> Cc: Chaotian Jing <chaotian.jing@mediatek.com>
> Cc: Bjorn Andersson <andersson@kernel.org>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Cc: Shawn Lin <shawn.lin@rock-chips.com>
> Cc: Zhe Wang <zhe.wang1@unisoc.com>
> Cc: Avri Altman <avri.altman@sandisk.com>
> Cc: linux-rockchip@lists.infradead.org
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org

Please drop the autogenerated scripts/get_maintainer.pl CC-entries from
commit msg. There is no single need to store automated output of
get_maintainers.pl in the git log. It can be easily re-created at any
given time, thus its presence in the git history is redundant and
obfuscates the log.

If you need it for your own patch management purposes, keep it under the
--- separator.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
