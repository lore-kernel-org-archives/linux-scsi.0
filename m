Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410762;
	b=ByWq1BIz0PWrPmNAinGUxAN2LYsrNT3F5xsHGrStgbXqGQdtCg0qhY5Nd8VzTncDfG52
	 aK96J+zdEYJ3BO77uT4m7I8rbFO4ph8TS8YVrJ7adYCYdi+ISeRvrCR3dghWf6Q/J+Mxe
	 bdk9GehljKqm1CuJCDsOvFngpyk3J4hABH65d640Hu9HHaJU95cUJRn4HGaF1Hd+ODbYt
	 QkVCr+d0CCGFiXTys2qDZFsAbwv152pxHGX7jkp1a8R6I379bGTetSXvP7iByex4QHoI9
	 bSsdK8uJ6hfge05082mG1Mztrxan1V/3MvQdWNV9Iodc0fSM7w00e1tSHXh9S0ff+7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410762;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=a6OQP1CADRPpfxrs1onc8jVzXEqVjEkkfI5bxPbCuoY=;
	b=CuIJ3IY66TWMdjDpl5mh0/w5Ih+zosI6L1UhiZWdnGx3eiQvJ3A0z4QZRqDkoDlZq8aZ
	 hi1QwH0SPSH2JTdlgyIkXyJp68nDPALilLiImxFetC3+DHtUq3yNn8x/CWB+zyiTMdScp
	 p67JQ2mbUxRsn6Mf3S59y/sSfN8Y5vASzDdy5d9x0g4zZw/KiWn6MxjkB7ucSUr3d3wEZ
	 p7VDBVIalRbqSK77dS2P5mEpxG4X3sNhmeImSX4/fcGuI8P1k0zdFIm7UmtZBjFC25hvX
	 VOeyCNtTXLNasno4bGRGXWAFsAcbhuZdWup1g8ST4t1BfoHrjPggVSYhoSL9N14DgDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3gmOW8H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE80606A31F;
	Sun, 27 Dec 2026 22:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3gmOW8H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3CEE1F000DA;
	Sun, 27 Dec 2026 22:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798410762;
	bh=a6OQP1CADRPpfxrs1onc8jVzXEqVjEkkfI5bxPbCuoY=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=E3gmOW8HnuTUQf0bhYF/TPDWMrepX5UZ6gOUwzTxXR0rwHIiqGgRZclqVe2cFsvJd
	 N5L/lHDxjD/rGjwrrt0lE5khs2Zt8ZaC3cnyGzDjY2Bn0tdgR/Ijnox2MYKGWXmWzf
	 djvOp8W3mtN29e5UuZpst9/2I0gD2ukHEwDpO7Pa8EubXTOrCAF9yul5VaSnLgrUle
	 HqdI9FkJZAcY45IxSKubB9mPHvEjLOpGydxwe8ocHD+ntxSSAfENPCLKHvBTJGPIUQ
	 BXnEktxVsPBIT196CNPu0m3FE7zKt96aH2yYBuzgt0Xyzwue3lorJ9n5z79POqG04Y
	 I4sudQ7C9RLVQ==
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,  "James E . J . Bottomley"
 <James.Bottomley@HansenPartnership.com>,  Nayeon Kim
 <nayeoni.kim@samsung.com>,  Bean Huo <beanhuo@micron.com>,
  linux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: core: Include scsi_proto.h in scsi_dbg.h
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261226060940.1490945-1-shengchao.guo@oss.qualcomm.com>
Message-ID: <yq1a4lqs6bg.fsf@mail.kernel.org>
References: <20261226060940.1490945-1-shengchao.guo@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 17:32:41 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Shawn,

> When CONFIG_SCSI_CONSTANTS is disabled, scsi_dbg.h provides an inline
> scsi_opcode_sa_name() that uses opcodes such as VARIABLE_LENGTH_CMD and
> MAINTENANCE_IN, but the header does not include <scsi/scsi_proto.h>,
> which defines them. Its users have so far included that header first.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
