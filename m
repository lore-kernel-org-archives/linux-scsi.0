Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426636;
	b=Bq6kwASgtgwTT55NB1YST01Ro4w/M1oI9GsyX3Q9MJJmGUccWjLxhpRFOlbU8qzL2ob/
	 1NVBQw9PqB0hCOw8cNdcJvwIbEZwbnKbMeaXv6L6s+zLrOpIFSBQF0ntHkmTzGI30mIMS
	 OXDHvflZhhal6RhpRDZLtdtA6adl6xWNJcnXF8Bfa1078mX9hzdln2WPazesSVsY69sQG
	 tbVYmV4jP3TVRh257RLTnrg5ADENynwSfAsp+SEImh85l9ur4gggKJQZy5/idIZJeGaUV
	 VkuUr+0bwrPN8lvVx+GP8hEiS4yGKrYE9wWfZ2de6jDh+9MderJYde1uKwtcLWTlJnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SXFA3TrPqC2+joXIs1+Bod/SyjEWLIRlxXcQApjEhX8=;
	b=JkjMdfy8zRY9L3AoFfZWAi7LLfVg3UJJUgToSrOSoHOxngFTm9lxejjvX3V3otCgkH0k
	 i+JmsGLkbSpo0iSJvWpiQH5kNHoaI8T4K3mgGsIcdzd4QX26dtt/YrULvHGpp0NevG8oa
	 fY66L9TKaKRPFdcllxj+cw3bFnnPbt+S9SW2Ds5RKeZT7rC1KnkXH9J48kwiH/qqao69T
	 HyAUEgwfcOImXGiifOd1opPlEFPyqkLVObnJDXs8hbw99ECEXscw3HzjDW81xsizU9uas
	 0qROHMYUTpr8BhnRmbyWcrfQA2zFCLAHJA2PWqxg+1MQeNeuAwNuW3cG567VqxjKAjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMpDrBVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8372A606A69D;
	Mon, 28 Dec 2026 02:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMpDrBVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4D91F000DC;
	Mon, 28 Dec 2026 02:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426636;
	bh=SXFA3TrPqC2+joXIs1+Bod/SyjEWLIRlxXcQApjEhX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iMpDrBVqkODawDQXVtodkIiUskyBHECpKvWwhpnNnvhdUD7RNt3Umvgyn6VxZc/hU
	 iM0xoi+BLyMvfRe1qTcUyU8ejVMdnF7VW6PSCyl8Tht3aWjayLmY6Ik1te/GUuLY6S
	 BWta4iL6VjThulR2/ufa/eX9T1x5rq74PpwgbNSVDGBGgHZUBfZ6wmnZK+qtZ5v5Cb
	 qDue2sVMwMN4sLJNFyclBmPkmxx6reCtthL/SdeRwq9uTEGgSYRkJdXP8xqyUBG1aA
	 18vVND7r94JHUN7dqL+b8V0+zNBWq5RI5DJRY/YubnpXolRYcgrtut1OcoIOI3aMMK
	 Y/Z2EcEkdjuLA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>,
	Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v4] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Sun, 27 Dec 2026 21:56:49 -0500
Message-ID: <179788642744.1776527.6938438956222334245.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
References: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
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

On Fri, 11 Dec 2026 18:29:06 +0530, Yadu M G wrote:

> Document the UFS host controller on the Qualcomm Seca SA8787P SoC,
> where it is managed by firmware over SCMI and is compatible with the
> SA8255P controller.

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
      https://git.kernel.org/mkp/scsi/c/d54a2964572c

-- 
Martin K. Petersen
