Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534474;
	b=cpjM2/eft0m0D9sgk95Xf646zLZL+Abt0rHWGDvUWXlwuFpd1x92D96eBMTXoiCiDjZn
	 3Z+kVHfUB8cOEI6UMUo7YTelosSXy5ja7mzFLfoiLWRaMfxb/JAsbBOk7mZutCCzcVU1e
	 9pJjkevPEz9o0EleG60bR3BccBl+kbYlG453jzhI/GWEAGMfzzffQ8ZmHjTOzTIw/jDI3
	 O2fwHFuZdZ4iS/FwMLKhJaH54GWpCWPLx3a4f7x5FDeVUK93QjSQk7Usj3RbCVv7izQOu
	 0ebBFUvQwOTd8/Xa4mUOlWepm03TFjfVasteiqVfKWT8kx1AO98fhi8Cpox+OvIEcGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JC+5W383OxrBDv3f0CgOJ9dCoQ88zy6apb6NwNX0XZ0=;
	b=cGutH2w8BSryXYPRVlcHmJL4jvXMZJtzXfYvcpLEHksHXNKyFAA5R9WX/9rN7I2CkJi4
	 5EXs5wj/BCK9cv/jhwuPTfXEYrFQaOd3aguAUJl7kTqxtz3lhuLiSNkr2LDZgs/DKPu8X
	 T2OoRlXqRhrTzZK2cMSe6RDnYrY06KA0PcsaxyorNXTqUNTb/BR5AjvwGdhRVUYkzmds0
	 +KmOQ6SdpXywSXWbe6sd2CNRJXj4P9v0rjiZst5sYaBHU0AlgrV72jacu6t0fHPjuUeIf
	 2T24bAzDposxTgpSkvWQmi99IiFqKFLqiS86SZpVjQkGR500DG1o8aateWkpg/xHNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVYQkgk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE73606A31F;
	Sun,  6 Dec 2026 05:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVYQkgk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB73D1F0092B;
	Sun,  6 Dec 2026 05:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796534474;
	bh=JC+5W383OxrBDv3f0CgOJ9dCoQ88zy6apb6NwNX0XZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVYQkgk8hQ7tpinzG7s9BpIruyNX1bM482BHXk4Hm+dq4EggnshOmmHIXcR+EQ5L3
	 Wfyb7vTlLNXyeTHaFGbLv9AgwCZkbcfzXVli5yQeEf3+7CYH6os19jG605thOwQ04X
	 D054NpdBlbhzJecDBHnhDfLVCxRqcDZEF+ka7uyTlKwKzrHXDls8q4DWJyVhwy3nMc
	 TiuYRLwWKctFNrghd/t06im8NyjI0kYhPy/vwVG86gAoVQ5b889O6LXAfxUu/hPF5U
	 8aLiD8g/VMSDEwHBi6A9ENujDTWTXWRX/iUfDeVPg6d814c0vXcPP5pxppooLx7oFo
	 OvLEBSSsAQ53g==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: linux-scsi@vger.kernel.org,
	Po-Wen Kao <powenkao@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Konstantin Vyshetsky <vkon@google.com>,
	Randall Huang <huangrandall@google.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	Peter Wang <peter.wang@mediatek.com>,
	Can Guo <can.guo@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] scsi: ufs: core: Add debugfs for PA TFS/FEC error counters
Date: Sun,  6 Dec 2026 00:21:06 -0500
Message-ID: <179598199046.702944.3033684707008290426.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125113435.1426680-1-powenkao@google.com>
References: <20261125113435.1426680-1-powenkao@google.com>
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

On Wed, 25 Nov 2026 19:33:58 +0800, Po-Wen Kao wrote:

> This series exposes the MIPI UniPro v3.0 PA layer TFS/FEC error
> counters (0x15C3-0x15C7) under debugfs:
> 
>   /sys/kernel/debug/ufshcd/<dev>/pa_err_stats/{host,device}/
> 
> Patch 1 fixes an existing teardown race by removing debugfs and
> disabling debugfs_ee_work before scsi_remove_host() removes the WLUN.
> Patch 2 defers debugfs creation until after device init while keeping
> debugfs_ee_work initialization before IRQs are enabled. Patch 3 adds
> the PA_TFS_* and UniPro 2.0/3.0 definitions and creates
> pa_err_stats/{host,device}/ based on PA_LOCALVERINFO / PA_REMOTEVERINFO.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/3] scsi: ufs: core: Remove debugfs before removing SCSI host
      https://git.kernel.org/mkp/scsi/c/cfab50c1f935
[2/3] scsi: ufs: core: Defer debugfs init until after device init
      https://git.kernel.org/mkp/scsi/c/c894f3478fde
[3/3] scsi: ufs: core: Add debugfs for PA TFS/FEC error counters
      https://git.kernel.org/mkp/scsi/c/c8f8cdcba61f

-- 
Martin K. Petersen
