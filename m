Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426631;
	b=BWeJngHyXxBFpSN+hTO4nb2YQiUJkUIhOCQXj57NGH02S4wiG4wT74cMSlErs0lG4a60
	 dN9BYpclz9GxhZhb0+37YvDMmEUKNz+jaTvrLBMkE1CfYSp6ieWpfHFGdyB91M3AIwaF3
	 BITGukh9haQyRiaeVwzCr1/nXrTymh52Li+zyBnOx3U8S9P4sokzJnC+mz80HUIzD8y/3
	 VlANMbaRjJSOD0Lhquo2+stnDHAtJI2NK6+gh9ykYR7KjvokLuy/OmOoqwhsegadwSXvv
	 Z3/Cf2o2aYLs3EMaVBoj2sgeRXNpQ+c2+GVeYDLVF6L3GNXeNVn6toGrq02it13PbWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QQgA7MNYeRW8nvhLLSHSGcN6bb2uxVJtVTaMDIPcmF8=;
	b=nFOGZXC9Sr9vzwEba7SUIy1Wp5msJqiycEXd1lV6uncKezxd97OlFkGoTZA+bR3L9c3e
	 irnN9FLAsAFSYSu5A+P8KQ49NqVK5b9FQPuOZpbRGb14DPrBOUhA9xZIp6iJWnFHQf4eB
	 FN2nGwYO9zRQ7luYR9hnslpqr0wGCs9lDiUhQ2amvIKNEPk5PAJh6ZP+fbDDBP1x1RNq/
	 MmlW0PXetCvGaG5KHrSFp7Uy57GJDm/Pf0OGkKj/80DU5wgZ4clrDSIN2df5l8KEawNvx
	 pt2DoYQ2vtYRHdATkyhKBSUbhSvO8d65rX/6TQ+3jllV8p0kzU+JxZIjtTh3qCzmvmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADVk1PwO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72FA606A686;
	Mon, 28 Dec 2026 02:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADVk1PwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD6C1F000DC;
	Mon, 28 Dec 2026 02:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426631;
	bh=QQgA7MNYeRW8nvhLLSHSGcN6bb2uxVJtVTaMDIPcmF8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ADVk1PwOxJcIF/P2wnIoYArTxggCTDunCZSdBEZrqpHIrRtN/3PornWt4EQHMgmhr
	 E0BnQVg+olrta0oyRA5xn/VoTm/dMiLel55SZWQFENBXIW9Db4mw7WeHgWnQdW1P1V
	 LXiaVjCqWbHlgdwc98USlCaB3W0iFoc0l86tUB2DX3p8p7ROUoOz9hIyXf0bry5C26
	 Eic8aEVx7GcNUH5w/HHMLTVWEXlcFP15VoTm03TFEOOKh+JI94mamxmYTaBbDuula+
	 PP2LtBycxlClPNPrUc+CsiTIoeAnFcPufpTQWUG98+IJa8KdvIRcZz2/Y0mb5idDox
	 8q36ObCKqoSEA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: linux-scsi@vger.kernel.org,
	Po-Wen Kao <powenkao@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Konstantin Vyshetsky <vkon@google.com>,
	Randall Huang <huangrandall@google.com>,
	Peter Wang <peter.wang@mediatek.com>,
	stable@vger.kernel.org,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	vamshi gajjela <vamshigajjela@google.com>,
	Chanwoo Lee <cw9316.lee@samsung.com>,
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Stanley Chu <stanley.chu@mediatek.com>,
	Can Guo <quic_cang@quicinc.com>,
	"Bao D. Nguyen" <quic_nguyenb@quicinc.com>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] scsi: ufs: core: Validate CQE_UCD_BA before completing CQE
Date: Sun, 27 Dec 2026 21:56:46 -0500
Message-ID: <179788642730.1776527.8368474050795182279.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209072155.24354-1-powenkao@google.com>
References: <20261209072155.24354-1-powenkao@google.com>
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

On Wed, 09 Dec 2026 15:21:43 +0800, Po-Wen Kao wrote:

> In MCQ completion queue entries, command_desc_base_addr packs the UCD
> base address in bits [63:7] as CQE_UCD_BA and the SQID in bits [4:0].
> 
> Both ufshcd_mcq_process_cqe() and ufshcd_mcq_compl_all_cqes_lock() test
> the unmasked field to check whether a CQE is valid. If a misbehaving
> controller emits a malformed CQE with a zero UCD base address and a
> non-zero SQID, the unmasked check treats it as valid. On UFSHCI 4.0
> controllers, or on any controller before v7.1, subtracting
> hba->ucdl_dma_addr from 0 underflows in ufshcd_mcq_get_tag(), causing an
> out-of-bounds LRB access on v6.5-v6.18 or a WARN_ONCE() on v6.19+. On
> UFSHCI 4.1+ controllers from v7.1 onward, it can spuriously complete
> cqe->task_tag.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: ufs: core: Validate CQE_UCD_BA before completing CQE
      https://git.kernel.org/mkp/scsi/c/b3e9ce5235f1

-- 
Martin K. Petersen
