Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426633;
	b=4VGewWIGjPSNFmA7Jldt+pJ+YnFJRkJ4k3tXFmgAMLm/VRYN+ajV1/skLpG7+qsDaCfk
	 I3oBmu/TlX6xL40sfeCaKy9UNIw0ZEX/0r3Zm0tImX7HRcmBKTZwjkPp5Q8lbuMxmWNQ9
	 k0w2gu+2Xk9m/UcqCH5JDJcsmT9IgH2WoRXwGlZxtmo03QfFb5SqWIaq925j3819vsGI1
	 prQB8mivxwr/4rA3qYDPpkcZ5fyfrnT9ov6AHj+YrkrIcQgRM0we/QbNxNOPezmblaSRR
	 56l/mLYptXTq+E6vUn1BEy16YnPv0Z7fCFZQVw9rszSkMuUD3q7eWvxa/AU9/L2K8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xtFsn3GTGTQBYahGcIxLRbx4xc8YKcpnRZsqW1D6cSY=;
	b=YKfBOQmcrG09R5qAiWzGWN1PP0t/74JjDCpAvfYCnxsk3L7CejW8vlzjsHUGPlYvZjPJ
	 0q2T1YpMgfKxx0OXFeeUDoDQbt8byxgdrRdoiHZFZKaI5KgY2Uhp7vJcSosuHmbMRDP2k
	 QEnIEmc0B7OATRGrkLWwYYk5649NjLtM9bAlLGvSUzaOg2QeZZBntXNE4S/ZPLmMlHsgz
	 1QfL/xfqJfjv72UAeJbA3lnMobN8RlLluU1jYhoZ1rl5poOcxrRDAo9md2sI5WffVBI/0
	 t9jPoZOErTgUXSkiCjtkVS3NYUWvyr4/rJ2a0Fu/uFegwl8MNLxD4ySavCpS/2oeibg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UT19UAmw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECFF606A69D;
	Mon, 28 Dec 2026 02:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UT19UAmw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D459B1F000DD;
	Mon, 28 Dec 2026 02:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426633;
	bh=xtFsn3GTGTQBYahGcIxLRbx4xc8YKcpnRZsqW1D6cSY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UT19UAmw0r4SUzHQddgptFcccd0evzTXEqif9rCUSoi4SV6vumNkB2y/iqVZxgEmG
	 ojmcDeLT2GM+d3CZfEmNbfGxw57SqrRn8F/J234pr0mMEqgruPFUsh2uryM0vAVjve
	 u0JAmzzj4cb/AK/lOvw/5PFPDomyRqoA3oG7Ht+Ye71UfjTYIQFbzDfm50hblvxGZG
	 VoGi4xXquFBzD7JgyTwkai7iU3139mzwMuDUdeHvjkB3Y9BK9c3aqiuo+l1mrWOT3q
	 Y4Xk9Qb96VFzQlA0mV5wySmXnPeli9fIkhZ97b/fOjbo5AVOvn7nCq6xTcX6IuLqXx
	 DSmslUW2MUGTA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: linux-scsi@vger.kernel.org,
	Po-Wen Kao <powenkao@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Konstantin Vyshetsky <vkon@google.com>,
	Randall Huang <huangrandall@google.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Bean Huo <beanhuo@iokpp.de>,
	Stanley Jhu <stanleyjhu@google.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Can Guo <can.guo@oss.qualcomm.com>,
	Peter Wang <peter.wang@mediatek.com>,
	Kees Cook <kees+treewide@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] scsi: ufs: core: Support multi-run FOM averaging during TX EQTR
Date: Sun, 27 Dec 2026 21:56:47 -0500
Message-ID: <179788642726.1776527.14547697852714184939.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209062318.3749399-1-powenkao@google.com>
References: <20261209062318.3749399-1-powenkao@google.com>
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

On Wed, 09 Dec 2026 14:22:54 +0800, Po-Wen Kao wrote:

> Single-shot RX FOM measurements during UFS TX EQTR can exhibit
> run-to-run jitter, causing suboptimal TX EQ setting selection when
> nearby settings have similar eye margins. This series adds configurable
> multi-run FOM averaging and full-precision FOM sum ranking to TX EQTR.
> 
> Patch 1 factors TX EQTR steps 3-5 (applying settings, triggering UIC TX
> EQTR, and reading RX_FOM) out of __ufshcd_tx_eqtr() into
> ufshcd_measure_tx_eqtr_fom() with no functional change.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/2] scsi: ufs: core: Factor out TX EQTR FOM measurement helper
      https://git.kernel.org/mkp/scsi/c/7fc08654c453
[2/2] scsi: ufs: core: Support multi-run FOM averaging during TX EQTR
      https://git.kernel.org/mkp/scsi/c/fa21dd6d3ed1

-- 
Martin K. Petersen
