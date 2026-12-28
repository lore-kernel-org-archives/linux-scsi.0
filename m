Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426623;
	b=rn3Orai/Lp/fvlt+Qvo6TuZncGIFlavF7K1eSONnlW4XXsH16CANjcL0cV6e16iG6Q/W
	 B8hGCSkRJ0FUdRPiHUGvyeU21K35z9VKs7UKW0CmJD0gYNTS0E5cTNkWTZSfcG/t+YDhx
	 CLK+1XFkkFgUvjLB4gmoyeuWr1cqLbzW+yeauIjx6boQIPCJREBToenZMpds1CIULXTa8
	 t4asOY9wqGxVcnTSz8d699JMoxf8ZV4ANLtx/w/ijZjwofVLN7qaur2DKvi56drNOaZAn
	 WqA7zQLgeZAEDLARQqHZpT5Ljq1TyPmPcyqv6eU/aSrWFTRVRakpjLVgr9I+b38PJgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LcRoMzN89Qfwm9QHSbPprx/EfwnWUGB3ThYeK6Ifku8=;
	b=hHu8GB5+NDqViJSOfkJIJy8ApTSjumdkLQUA3FxqXbZWfyNsHANBxFITP2onkC0Ys2Wv
	 cPsiufcTyFEO2UHY6rZrb5iG+5vlA45bmARaMX8kIU7yDQxMrhPhairhe4u7MP0dkhLTM
	 iFCGe2CJfZi9m4Fw9b0AIpdirRtMQixAADCZmYnnatekRNGPqeRFHW3YJP+rTtvJ/WW/h
	 qLHKIMx6L+GwpZuNtNOqz9TmRqaAK8RXIIPIEO2J8gglHmwuF8vAEfudolAZ0JQ65FCfA
	 q5EvX5tGkcf4nQf1RZfa8v6A2ykCroVrGpUFF/mKdfIDPwnNZhAzY16PlybvrwjC3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POYi8bJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB76606A6B3;
	Mon, 28 Dec 2026 02:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POYi8bJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED3C1F008B5;
	Mon, 28 Dec 2026 02:57:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426622;
	bh=LcRoMzN89Qfwm9QHSbPprx/EfwnWUGB3ThYeK6Ifku8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=POYi8bJNNvk7MEosp3bg4a1mSUM3Z/Uy/Q+8/2kkfEAK2P5f/OMdgruDXu5LYrE3s
	 p98pPyOKEJSg+DBVvkKdPZdDtFoonY5QjCCSUTzbBwJgH/S1HJ+AKvowkYHZIUUfMq
	 Um95LUKX+LJqSzHAjHctsH9iE+lF2uPFBidvcodAcbFljC4kxoRhoK1+B8jBtqE+e1
	 irto05xZtbHA/wTbaVwGqPAamxepbMlAwVjsmTzazygX17xOwtw8xCMFRdbdc8FdhO
	 jflx1auf4Y3i3R8XKJ94bOoAZ/TBLofjywBe7H6G7dLt4ELZhdxCoXYUCgtCJ+3vaJ
	 wcXPfUpdLd4ew==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Bradley Grove <linuxdrivers@attotech.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Ian Rogers <irogers@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: esas2r: Set .owner = THIS_MODULE in esas2r_proc_fops
Date: Sun, 27 Dec 2026 21:56:39 -0500
Message-ID: <179788642766.1776527.12897407947779694552.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206172040.3906027-1-irogers@google.com>
References: <20261206172040.3906027-1-irogers@google.com>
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

On Sun, 06 Dec 2026 09:20:40 -0800, Ian Rogers wrote:

> esas2r_info() registers a character device via register_chrdev() with
> esas2r_proc_fops, and esas2r_exit() unregisters it on module unload.
> __register_chrdev() sets cdev->owner = fops->owner, and chrdev_open()
> relies on cdev->owner and fops->owner to prevent the module from being
> unloaded while the character device is open.
> 
> Because esas2r_proc_fops omits .owner, both cdev->owner and fops->owner
> are NULL, allowing rmmod esas2r (CONFIG_SCSI_ESAS2R=m) to unload the
> module while userspace still holds an open descriptor to the character
> device. Any subsequent ioctl() on that descriptor then jumps into
> unmapped module text.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: esas2r: Set .owner = THIS_MODULE in esas2r_proc_fops
      https://git.kernel.org/mkp/scsi/c/30d889a834a8

-- 
Martin K. Petersen
