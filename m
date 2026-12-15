Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308057;
	b=yXA8+tQ4HE7QMNOnoKI1p7P0Jbzwy6/ou73bf9cu/Gj3bpNetSkvcZkxd47Uy3D5i+D7
	 U/mBMKQlaaMQU+0wTNuS/fHWL8feIKtuEL8aSLXwhd1p8xeVzIQjdN8JhrLkC6GQ8S22m
	 VXUK8b+lqVfTslUu0/Mk/kHGVKWQazrKBmHjPIGfuTLUYNKx3hYPCtCmTMqa5cGuuQ8QJ
	 nHEbcSS5fbcKqks81sHDIwrsO6SQw3edoMjpgFb88o6N1tvT0OUrEYDdI87SOBMdT7fGA
	 +nrG7KdEd8lGUyty2MdvNDI6WxXmmAMV19r/zcva7KzWV8uPCpvqtsHTRv+bXy1uSBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JC+5W383OxrBDv3f0CgOJ9dCoQ88zy6apb6NwNX0XZ0=;
	b=AqEHKkHvEOr22z03+BeWcoKRBw8Oh/UiazLuyXgHFkN5Pi2crZC5bSLj3i2G+Plo9gcJ
	 +v5yIN15FLp1JRaoHRE2ccWkD3VZHFSlQmDNxbK2pYcZ9IUCjm5AuWuBgb3OYvY4qdWAf
	 ThYoHfacHGoAvrYDVRo2uyAEvdS4iYzxK2TSxzPBPNq5t6IBVOnYOhO84iR84GBbt4vV5
	 OO2IkqH0ZvrUPPBXn4HcHoxy9YjXHcgEoAPtbKDYnsb9534wdDL/G/axfy9A5Tzc49wHG
	 xtzlmwuEUR0XOBp89pyVPtp6FzVNB71NEtdUauMuyggjb5csO8LVs9EiHw/WDRS9uRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4GDOHFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B94606A33C;
	Tue, 15 Dec 2026 04:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4GDOHFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001331F00936;
	Tue, 15 Dec 2026 04:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308057;
	bh=JC+5W383OxrBDv3f0CgOJ9dCoQ88zy6apb6NwNX0XZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V4GDOHFw0ki5g7PWEHOLjmq6ffcXPuWqfFLxMq84icnOEG8mlW9z59BUTLGw6j4J9
	 HTwl/FAwOFASSMW7KG+q5ImQtMYXd7j6PTsX1mPWYCBZbA1REUCupG0I33sAM5OxbT
	 T1P9gECwfyT0SsXcrFaOeh+Ocu35ZDQqiqW3tqfCcBV1U/Irhsii6Fkp4sxZtDVhSy
	 ACQcgHiaYOK3ByKKC1LG9ieZ5WlvmAmSobJLfCLfxN1mkoDpPG0zfi35rBDAhfrnlE
	 5+ycLmUEnEFj+HG8gunoQEEA10PVIp/+v7JdK2c19YC32TnzjEe6BdDBt+MxyK0d5V
	 XV6p4xw0/BF+g==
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
Date: Mon, 14 Dec 2026 23:13:55 -0500
Message-ID: <179730176494.1442515.18378837435156311627.b4-ty@b4>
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
