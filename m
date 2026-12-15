Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308049;
	b=lj9j9sHCRy3bUeLAg8GBE2nFnRcwiknGrkSbYYBKhKhnWiFpZI9OILkKlE1VagmZorSu
	 SZN87/IiinXb8P/HaMIH+GaIqmKES3Thlckhh+vQVxcaO5ZNbh1msbtd12A1W4hSJRRWm
	 J/Qj4ABU9Ec9yoPtahJFC/Hgja+pxJ7ew1jxtHS3ddegWnRPpnVovjIQYTO0gRtibZUjd
	 qrwg7zSNxChCbsRjeVntgD678ztoxheGsZEW+5/GEJDefXStRAsyc+u7sUbJBGu5j3B2i
	 BWgv4Yn3FybQtiBrYso5ZUT6Npxlh+WskIwsBBGnCbhMODyo6SEQ/T5L0hUr/OregOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=erH7IIloAb8befQWNNT71alyfsRoFN3aGbgNTy8FIAM=;
	b=G1kDJ2majZidYOClSPQOK5TS39xFLu2dHqonipVHgEmjoLbCjBtIdu3AdmWpKN2Xj9aP
	 KAeIOyu5XRKebg79uV7oc1va8phijuQSbsZZ8CPgtBPkjp6n6vSkO0v3GoDu9zKG1W79M
	 7W5Kj+nfb+IUCuT9QpNU0DSmPbKMJHPGEO80C9uTIfeeuhnzqoWiYsEqRYWpT3Ur1VdTI
	 d/X9dZwG/Lf4LiDViQ1txyButFR5Jq5EiBPcQ5svSbtLFFSDv+ndoSKYFNcvt22IWUo4G
	 CHAnBGc8fegIG+8Uvcqx+eQx1vO4k4OpQ+l/6t+eNUbyXJZ6dbQRe+sG6CVuOO2OwgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ata+2UPP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA32606A31D;
	Tue, 15 Dec 2026 04:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ata+2UPP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22831F01565;
	Tue, 15 Dec 2026 04:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308049;
	bh=erH7IIloAb8befQWNNT71alyfsRoFN3aGbgNTy8FIAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ata+2UPPWNrB6SdjpthP5kjV2f16fUpQEowZKtsRnQdyP6jlkwPoQC8EEaXQYytKW
	 iQQzzKRyFjYfqsJJC3yo5UWGd9BZiVZVB5lDBPQHlARQwi6k3rj+CkVddAv2yGByAU
	 9Uc5IHSM5f9TKrYGRRqmBW3DPI2178hHpYCzo/zt/vZzdpefdQR6+Kj9MTZVjLONhG
	 cqBh6Jh7pIdpaC5feaRhq/GIxI4vECiMfpVPGWjc7GgqpB+Vi3lShwxIOA9AFnzE2w
	 vyqOq/SF2uLurBKzPQkrW/ODXoNjnoMHng3626XkN6JlfoTseaPKCFkMLBiGjVErqL
	 GGQjWNbL+WXQw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Tyrel Datwyler <tyreld@linux.ibm.com>,
	Brian King <brking@linux.vnet.ibm.com>,
	Brian King <brking@linux.ibm.com>,
	Dave Marquardt <davemarq@linux.ibm.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v21 00/13] scsi: ibmvfc: make ibmvfc support FPIN messages
Date: Mon, 14 Dec 2026 23:13:49 -0500
Message-ID: <179730176518.1442515.1777196518807820075.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
References: <20261202-ibmvfc-fpin-support-v21-0-f678de2c7bb4@linux.ibm.com>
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

On Wed, 02 Dec 2026 11:28:54 -0600, Dave Marquardt wrote:

> This patch series adds FPIN (fabric performance impact notification)
> support to the ibmvfc (IBM Virtual Fibre Channel) driver. This comes
> in three flavors:
> 
> - basic, to recognize existing FPIN messages from the virtual I/O
>   server (VIOS) (patch 6)
> - full, supporting additional FPIN information and using its own
>   asynchronous sub-queue and interrupt (patches 8-12)
> - extended, supporting FC-LS-5 (patch 13)
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[01/13] scsi: ibmvfc: fix IRQ leak and guard deregister on channel reg failure
        https://git.kernel.org/mkp/scsi/c/2144ffd13822
[02/13] scsi: ibmvfc: fix potential clobbering of rc after failed irq setup
        https://git.kernel.org/mkp/scsi/c/782e07579d78
[03/13] scsi: ibmvfc: fix potential NULL pointer dereference on failed queue allocation
        https://git.kernel.org/mkp/scsi/c/c762968fbba6
[04/13] scsi: ibmvfc: fix stale rc and IRQ mapping leak in ibmvfc_register_channel()
        https://git.kernel.org/mkp/scsi/c/1962e80246ad
[05/13] scsi: ibmvfc: fix resource leaks on partial queue allocation failure
        https://git.kernel.org/mkp/scsi/c/19f958f5a2b5
[06/13] scsi: ibmvfc: add basic FPIN support
        https://git.kernel.org/mkp/scsi/c/00a5c93d9660
[07/13] scsi: ibmvfc: add NOOP command support
        https://git.kernel.org/mkp/scsi/c/2bf55056fe26
[08/13] scsi: ibmvfc: add FPIN extended flag and async sub-CRQ queue handle
        https://git.kernel.org/mkp/scsi/c/f65a480442c4
[09/13] scsi: ibmvfc: extend async event handlers for async sub-CRQ events
        https://git.kernel.org/mkp/scsi/c/247a0efc1cd9
[10/13] scsi: ibmvfc: add interrupt routine for asynchronous sub CRQ
        https://git.kernel.org/mkp/scsi/c/2d29dc2f37c9
[11/13] scsi: ibmvfc: extend channel registration for async sub-CRQ
        https://git.kernel.org/mkp/scsi/c/91c51cc60bd8
[12/13] scsi: ibmvfc: register and use asynchronous sub CRQ for events
        https://git.kernel.org/mkp/scsi/c/d0bc9a4bea0a
[13/13] scsi: ibmvfc: handle extended FPIN events
        https://git.kernel.org/mkp/scsi/c/e7ede6d693b3

-- 
Martin K. Petersen
