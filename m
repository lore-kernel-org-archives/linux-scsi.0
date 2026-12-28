Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426629;
	b=rocM1FoBfHEM0H6sAGQpOZOupvfsk2sN5t5CIZ5GvQNB6+xSGRyf09IJMIJHpbQwqg33
	 eOJKLbUe5RDXynG3OOF0+K5Hxmzx4LalH1woqN2TLiR22RylefG9Xir7u2Nk242hjzHAU
	 3BQp86qy+WhJaOKs7LHe/74Cxjfx+HaAwmlbqP9fiNSnAR54nW24Td/FhC3slcgyWrS0B
	 h3/4HveBH8JjQK2y0NiwT8sy1jy0fUNTD5KPTS2Jti53pL1sbdY39otv5rtV7ZmmGYMdQ
	 SoDnFpXLpw72zO/b2lBBuoQ7+EpicBjqlTfyObN+x4P4V+/Qujfjhqfp9UJLN/gsmrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PBbXdHc/zgDS4l8y+dafjwvzZ3VLIqFQJRCKqRtQbgM=;
	b=ikD/2ZzOfCafYeSugtPfCgx/fXP9X1Gk2METZg+k8jPN4tODuSoz+hlWrerFFCmn0jKV
	 IJ/YWvdH1fa+120x2DA9p9Ged+FAIKofZWynKOgjcuJoecDVtVo+OKFOfOXl2aP64RyU5
	 qp09CarAc7us5EgDBgDF7IMexcwrr3MUIhUmKi08XruEHM5H20fN88tg2kAPN5hTJxChq
	 IFkVtJ8wRWzDIsID97mdEai28ScSwe6n05CXBAgqddhivzp9R+LXVuB3fCvHh3t3WqODF
	 ewvmjiNLu0PoH9uQ4DkiEzzNcLT6I2I1ylsEIYz9MZzyicr8ayoLsIM8EfKX5zH0sgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZshhvES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D261A606A6B7;
	Mon, 28 Dec 2026 02:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZshhvES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DE41F00AEC;
	Mon, 28 Dec 2026 02:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426629;
	bh=PBbXdHc/zgDS4l8y+dafjwvzZ3VLIqFQJRCKqRtQbgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FZshhvESQtycrhIjxjzdMMOwo6PajghmElVg0h2M6B1mOlyHRl+rxtIwWVvYB/kwe
	 +dJgSaAvyodlt5K0L1EbfWoArHBOCwb4vDuIL7NjwzE872R4+btG7MYWXTIihBZPNS
	 U5pdpEXT62cNgMXH8THUp91J92h9xqO6svnuGEoipdilE7jIJ0Kb72qbblPhKwXJeU
	 OkCpXMc9j2DFnQPyXPyha9JucEeYLT5+2wcNfIeVCnuHdZ5gvwHXLOJKBkQrmYzfNT
	 62d7oMCOne+JwXw7/CQOiV2G4jk8+9Ct+u1YrmTNDz6Zq0/zsXBfnjFOWn9ykDgaLF
	 ztq9E38nThNEw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Karan Tilak Kumar <kartilak@cisco.com>,
	Sesidhar Baddela <sebaddel@cisco.com>,
	Narsimhulu Musini <nmusini@cisco.com>,
	Yuho Choi <oss.patchbox@gmail.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: snic: Disable the devcmd2 WQ before freeing its results ring
Date: Sun, 27 Dec 2026 21:56:45 -0500
Message-ID: <179788642765.1776527.13223110909870408924.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124180234.400564-2-oss.patchbox@gmail.com>
References: <20261124180234.400564-2-oss.patchbox@gmail.com>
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

On Tue, 24 Nov 2026 18:02:31 +0000, Yuho Choi wrote:

> vnic_dev_deinit_devcmd2() frees the devcmd2 results ring before it
> disables the devcmd2 WQ. The adapter writes the result of each devcmd2
> command into that ring. When a command times out in _svnic_dev_cmd2(),
> its descriptor stays posted on the WQ, and snic_remove() ignores the
> error from svnic_dev_close(), so the adapter can still complete the
> command and write its result after the ring has been freed.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: snic: Disable the devcmd2 WQ before freeing its results ring
      https://git.kernel.org/mkp/scsi/c/ae24078104de

-- 
Martin K. Petersen
