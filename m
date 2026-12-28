Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426624;
	b=KC+p13MclnI5W07xq5jNYCY3uRgBEdhHlAkklMTv0zMevDQRTbojwZNsXec/sJBewwSy
	 Dj5IV4+1f6TfbmOMfmbF1OPIvXvUTpRoT//jWY9ZL0UWY2ZRxjZiUQV+uCeXuXQFIkrF+
	 j4ZHnH9kOSEG/9b4vBy8Jr6VvRXNQSF691omolSq8wfbino/FebxxejKQKfa1Q3v8wu8d
	 kMD+fLlkBPkrNg7hAkgbl+kdByiPIe+n/uSZMJdv9XfuHLJXbKKV9xe5sItlzR7W9UJFM
	 G8WS9r+S5uFK28Z6xRsmeBFcEhAU5Mdbj8asXJoHvbRbBT/Obu203k4dR4r1DtCkuXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jLvhA7dRnjj15+4aJ4R3WCwKUVEKVQaI46elsfh0R1o=;
	b=pK7UFOVzdLrR45HnM+AVNEfwq/JAdnueTeGtSnrlhEB3xz214+n7eR84D7w6ZjZZhxky
	 0LxUQZVIqH/ESlhHEpJdVeebwW3NWI+pJtdNdjkRb986MjUuWxBWHE7gePMgRg5bFLCuH
	 rsbyHu6bYxHgvUFXJ0ZanZx19S4gTAEUjw/0WMMkJr/fpayv7GaMNYdOcKtmHA+gHszRA
	 GpOslnJWcZiKcD4/UFzn/cwsxopT1QgOVV+ZTtlzpf08vBzfr3R+FZ16rBU+Yva3CsoJB
	 XNXp2FjQ7QAkz9kZ4LwAw/5kaT0qIXSoQ7FTDQfji64/b95/jkXUr69M7dnoK4kGoeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSx6vEZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83940606A695;
	Mon, 28 Dec 2026 02:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSx6vEZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED2D1F000DB;
	Mon, 28 Dec 2026 02:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426624;
	bh=jLvhA7dRnjj15+4aJ4R3WCwKUVEKVQaI46elsfh0R1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PSx6vEZPNbf4CxkQN3MLFQMVHMQSxdXXEBsmSAEYflQy+heR2FRc6vi8/N1Dlc6gT
	 vScDQjkeyI+olC2TJneHauVzVN9duh9aQ/zFKpr9kKxP9SQYM2xEA571CUwYYMq2rm
	 v/C0hgmVQCM6/kIGhAFnnfDcA86HKeYTv6eHFVp+8otI0jSxCZYeRRbscxmchVuneG
	 /hC3DSaO8VJBe7lV274nDejmtcojMIqamr7AjhFb8pDTCUfmnycSP0SIudAXr01q1H
	 FY6qHgJ4PHTwXXLvS/Jl85WOn5IUhoqthll/DcuQLntrJIb8CgVQIb/mbBOX+MxwhW
	 i3H6jB0GLoj4w==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Kashyap Desai <kashyap.desai@broadcom.com>,
	Sumit Saxena <sumit.saxena@broadcom.com>,
	Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Ian Rogers <irogers@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	megaraidlinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH] scsi: megaraid: Fix uninitialized DMA handle and passthru length TOCTOU
Date: Sun, 27 Dec 2026 21:56:40 -0500
Message-ID: <179788642759.1776527.18411683422673133560.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261119170522.1516239-1-irogers@google.com>
References: <20261119170522.1516239-1-irogers@google.com>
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

On Thu, 19 Nov 2026 09:05:22 -0800, Ian Rogers wrote:

> In megadev_ioctl(), data_dma_hndl is declared uninitialized. On the DCMD
> path, when uioc.xferlen == 0, dma_alloc_coherent() is skipped, yet
> mc.xferaddr = (u32)data_dma_hndl unconditionally writes 32 bits of
> uninitialized kernel stack into the mailbox command sent to the adapter.
> 
> On the MEGA_MBOXCMD_PASSTHRU path, pthru resides in coherent DMA memory
> shared with the controller, and pthru->dataxferlen is re-read after
> mega_internal_command() for both copy_to_user() and dma_free_coherent().
> If the device modifies pthru->dataxferlen in coherent memory, the cleanup
> path can over-read data or pass a mismatched size or uninitialized
> data_dma_hndl to dma_free_coherent().
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: megaraid: Fix uninitialized DMA handle and passthru length TOCTOU
      https://git.kernel.org/mkp/scsi/c/a9a2760ff3ce

-- 
Martin K. Petersen
