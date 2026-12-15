Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308062;
	b=nbq4V6Hx3k5oNuuSl7xWhaEtNtSQrt3GRYSDAeXSK65SybxYJQnhzjYx5SGt7ouTZk/z
	 55YTdpLpQvp4DPxrzfN2Hjklcnkh63akacvpOEJd28IACVwJMSvEcYg0QHVjALWbKq82c
	 BQD+Srd2imJwdvjANbMrvr/L5r+EaeAutI35IGcTD9xpZ5SQMABwY1YL0MKpQg6J0hfpf
	 5G/qlIseOlPLu38GrEannyFwSjN5lAGscux3jBWKXSd7MElkogx/D2YSgUaeSi6wA9kVS
	 N9uM8UaEALoPuHkEdxKo5y5MEWp3PqPm3cdYR7ywA7yyL8OCIViwyttohSnST5gjQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B5CtCf9Qd7pHeT4kwSfKfeGtkoP3Bcz3Y/CwwDTjtvI=;
	b=UtVKbLkpnytMt38ufcPJZeC7HP1gt4GsAayjwBLVFyJYjGZyQnTY8t4Bg9z0l4bfNueu
	 3Bg5JglCPsncFJ2IXAu/7qSx1lnRSVkKgOMltIN+34X/rJ1M42pGe5lEDoBeg5MAEo/Ek
	 xFL6U4eCv1SstsfIC/W5/D/9jvkQPACZWJVLpZvrdS96lZSUeLAw5RLzGdUrtaQU2d0Ft
	 vdMeFwvRlp12At+U6CERPXtEU4sUQ9ei7XW1NtOIsoitOG72qzB392Kf5yE/FudprB1Up
	 c1RroNROOMngJonXF+ajTvBZ4+G4h7bfP+25z8yifWAAhxNdjb5FbZIDNdYol4A4sSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1r+U64g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25467606A336;
	Tue, 15 Dec 2026 04:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1r+U64g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2E821F01570;
	Tue, 15 Dec 2026 04:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308061;
	bh=B5CtCf9Qd7pHeT4kwSfKfeGtkoP3Bcz3Y/CwwDTjtvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W1r+U64gI63JuvO4oUCFUdV7uBkL6N6zeOyx+oSeXeUY1gZ/rem2OlHIl5UAZ3Niv
	 8xEGt8KCSccoGwfWAEEnzFlFGK9M6l5WH/JDd0Q/45fGRddsk+ZwQOFDkAcyU5uwdh
	 9/ApgGMTvaITBU3r9bjInlnBHO7aHPQ3NSkyw6xIrsOQNftCVvnoLhDDAuTPf3YF9z
	 PasikhiuC6u5+sU+8JiiAf32zgPrAhCZ6PU1pCJlY5To0+ea9tWDdJ//lCB7ecj0Yq
	 abMaGpMjosL1d/5leIsfRsTFX4polf/V1n9vVWt2FxM/T0I94H6866+2ozbiTG6don
	 UI06rQLX/Twyw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: linux-scsi@vger.kernel.org,
	shao.mingyin@zte.com.cn
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	James.Bottomley@HansenPartnership.com,
	alim.akhtar@samsung.com,
	bvanassche@acm.org,
	beanhuo@micron.com,
	stanleyjhu@google.com,
	jmeneghi@redhat.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] scsi: remove dead code and redundant checks
Date: Mon, 14 Dec 2026 23:13:59 -0500
Message-ID: <179730176525.1442515.583094806915540729.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261106223604417bkuf4vbx-Ya08zJ57wNur@zte.com.cn>
References: <20261106223604417bkuf4vbx-Ya08zJ57wNur@zte.com.cn>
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

On Fri, 06 Nov 2026 22:36:04 +0800, shao.mingyin@zte.com.cn wrote:

> This series removes checks that the surrounding code already guarantees and
> one store that is overwritten a few lines later.  It was found while
> reading the SCSI midlayer and the UFS and sd drivers.  There is no
> functional change intended; every patch is independent and can be applied
> on its own or as any subset.
> 
> Patch 1 removes a repeated offset check in ufshcd_read_desc_param().  The
> function already rejects param_offset >= buff_len before it reaches the
> is_kmalloc block, so the inner test can never be true.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/4] scsi: ufs: drop the unreachable offset check
      https://git.kernel.org/mkp/scsi/c/5a5781f19a26
[2/4] scsi: core: drop the dead VPD size check
      https://git.kernel.org/mkp/scsi/c/a803c02a2919
[3/4] scsi: sd: drop the dead nr_blocks store
      https://git.kernel.org/mkp/scsi/c/8c929d5fc43a
[4/4] scsi: sd: drop the dead -EOVERFLOW branches
      (no commit info)

-- 
Martin K. Petersen
