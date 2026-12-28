Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426619;
	b=nHv6OvSZO+3Lv6thJCfGhmEML4+arpoB6t4x4tZHly+jl7jAp9yzQf97qycUUoyWtvo+
	 VHFL0/K18aHR/U3Hy6UPHepOoaTrQVOoL1sX+u+P/YqTdGeUodZQnUAkjTpIJri8Ar1z0
	 7FpNPVFjO9DRjqmRG/nuP5Xa8YvH0d2FH2nyp8fT3tT/Zi9vbHneNXDnMgZsJAt/C98Im
	 qKcQyXXk0fgKLnuKQ2FCBvdyolWh2LCFz6fMEA3s+bcFJmPfmQ5ZLgrkREVXrv8CWp4s5
	 hDS/21rvooSG041ZU5m9JfF8sQ67ORFEOFcXjcPgJ25UDF2WU/fREC3lRBlngnHzyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MkCLzgOrs1vLHi/l4wwc38x5UPgzE4db9pXFWBZ0w28=;
	b=bkecdfJ4cwinhfT2gmyEhqd8U5a1OhrlQYB2EbN28c5tRlVyt7Jnz0vcKd7ijvKaHkIA
	 QBR/Qw+kcVFFillXd/zQJIZSy5o8n0XY5rqLE0f6eUve7yUbpG6hVdQaJbjAP4/krMiwG
	 p9XRKpvNUwvyt6hPy40mxVkm0yRY2gbLA4gQkDNJ8C5237PpNJg+hfJQ/NruNxW5hvhoJ
	 TASZar360X/wPsmMUs9AZs6ODw2u7txMCnfuXrgdOlb52yxTvyBfvwiCY3oMbpbc/LBdP
	 ecwXRUDB40OBmOZezc2V8nvczWwBvLTVEs17m6/xsQyy4+CssTtRC+PKxErbdLJ1/+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWz0odqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33DB606A685;
	Mon, 28 Dec 2026 02:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWz0odqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51E3D1F000DB;
	Mon, 28 Dec 2026 02:56:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426618;
	bh=MkCLzgOrs1vLHi/l4wwc38x5UPgzE4db9pXFWBZ0w28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KWz0odqCtVAOgZJITPMP5MpeDvuo4Wm60v1r/OBDJ9mPpUdnCKtPXIzlqveg/wpuS
	 q5zmGNS5U8iYS1hGF2919kVMGKlaNwn7FFpIGh3B46eN10wAk8XTx/O5t1zVapbInd
	 B/dhDB3DJkVoLqe6qnCVuXMzIrGeWRQC6NZOTojdHfW+jaGUijcNusrOoz16Eojnwb
	 QXNAmZ3lwQsLSwNdgjo8p0rZeXIc4AvqeWgkIfIHxDU7jWv/qUrZAtkVD+v5nTp3/f
	 DBnr7KsrXMyA9+7myLDqvf5XJK8ihXG5R1CQDYh+jd1YuTkthvkWRklTCG0OatTnUD
	 qlAJQfXbDyMVg==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: James.Bottomley@HansenPartnership.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Ajay Neeli <ajay.neeli@amd.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	alim.akhtar@samsung.com,
	bvanassche@acm.org,
	beanhuo@micron.com,
	stanleyjhu@google.com,
	peter.wang@mediatek.com,
	can.guo@oss.qualcomm.com,
	sai.krishna.potthuri@amd.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	git@amd.com,
	michal.simek@amd.com,
	srinivas.goud@amd.com,
	radhey.shyam.pandey@amd.com
Subject: Re: [PATCH v5 0/2] UFS: Add reference clock support for AMD Versal2
Date: Sun, 27 Dec 2026 21:56:35 -0500
Message-ID: <179788642742.1776527.7129895600976005381.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211072223.657495-1-ajay.neeli@amd.com>
References: <20261211072223.657495-1-ajay.neeli@amd.com>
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

On Fri, 11 Dec 2026 12:52:21 +0530, Ajay Neeli wrote:

> This series adds reference clock support for AMD Versal2 UFS.
> 
> The first patch updates the common UFS code to recognize "ref" as the
> reference clock name while retaining support for "ref_clk" for existing
> devicetree users.
> 
> The second patch adds the optional reference clock to the AMD Versal2
> UFS devicetree binding.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/2] scsi: ufs: core: Support "ref" clock name
      https://git.kernel.org/mkp/scsi/c/53e3e640c39f
[2/2] dt-bindings: ufs: amd,versal2-ufs: Add reference clock
      https://git.kernel.org/mkp/scsi/c/7d95652428a6

-- 
Martin K. Petersen
