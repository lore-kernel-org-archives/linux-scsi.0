Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426627;
	b=4YyxWnsP4ChsIDQhvrL0KPL/pmzZCsGIvaRnBE6ZsaTYraeGzjegOmkipr/CxSueBD1E
	 /8xP0B1foat7g1VbM/qqLXa2QlpTfFs5eiCfDvJg9jmhoTZz/i+0U5uaRQ//tGSTns3My
	 yo27AvvEFH6qPy+qOQE25GCP9rDf+5wkKEyMYbkXUHbFGCMkT4Mi0Va5Pyfn3usGQz/D9
	 y8596VHIFGFHbjWmlRrXbHP70YAM49OMxlzehKRJIqSDar2d6MK/gQfmyjXPk+FD5/vIR
	 Qd+ux1clJ5rtWiVuc/QR6WIkFAIEuDqnvu2WQNNr+7fL6Rp//IxRlsCbRY9FQlUEmqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z3g4+U5oFSFHp4r0g3CAmuoHus8xiBBJ6eWbVXiaLXE=;
	b=5ar9D/rzRU7KDjObPW/cpnWW6aF5SniCUgMHB7+M3DGDH+goa2TfXIXAhBmwZFTzkPLh
	 nZHAK7CMFIwD76Q6u6Pv9lsJsKRTMjxVejBL2Ed0MhJunzT48LReznLwN96dQ7R66jS54
	 b4TNr/aMl36BBYyRaPgyOw/pfBTs0S3bqdPFNYVwV5GkVdIPKbRj/6eSUT0LQp5SiB516
	 k8/YtoTiBFQ5LIoV7lJmtiiXv09YMqRsGGLSnZ+oHeberJI35XuBtoS1V56x8HoXIOmhc
	 P0nqxXPyXrEfhkKwDD7L4qvDfWAv/kLiiiN7EpiJ6ya/yf9oqCCmw+AD7ndJhx74UPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crEQwqAA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9F9606A6A6;
	Mon, 28 Dec 2026 02:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=crEQwqAA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8B771F000DB;
	Mon, 28 Dec 2026 02:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426627;
	bh=z3g4+U5oFSFHp4r0g3CAmuoHus8xiBBJ6eWbVXiaLXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=crEQwqAA8F1SpHH0046JcM+V6fprSasNqjskWmLCcI8MhS4JbNgpjEbFhDgMecjl/
	 nvlMv45stlpu86YcUhfEzYuvQn6ESynf+uLaqrxmEXWyNWNtnDntV2N2v8T0Bw9k0c
	 FfkYPHr4cm8GhwVmg5IqhwWfwHo0a1xbgdQzWAykmd3vxMn3bAxv34uGryozbHayG4
	 xQ390ePSXyRvQOoDTleNFVCReGk3TMttrx0H3z5OXvhFK/PC8Cyxt9Pm7FCaJ5IzRJ
	 rkoVYbqa46aT4iTx8qOk5o19esQ8GHY0mK+7pLmVPAVD4qwjJL4ICMTxZIckLP1iYZ
	 CWz7a7nnLdsIQ==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: Hannes Reinecke <hare@suse.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Ian Rogers <irogers@google.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] scsi: aic7xxx: Check ahc->flags instead of ahc->features for AHC_SCB_BTT
Date: Sun, 27 Dec 2026 21:56:43 -0500
Message-ID: <179788642762.1776527.72784800236941947.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122045310.17980-1-irogers@google.com>
References: <20261122045310.17980-1-irogers@google.com>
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

On Sat, 21 Nov 2026 20:53:10 -0800, Ian Rogers wrote:

> In ahc_linux_run_command(), the untagged queue throttling check tests
> '(ahc->features & AHC_SCB_BTT) == 0'. However, AHC_SCB_BTT (0x40000) is
> an ahc_flag bit stored in ahc->flags (and tested via ahc->flags at all
> 17 other sites across aic7xxx), whereas ahc->features has type
> ahc_feature where bit 0x40000 is AHC_MULTIROLE, which is never set on
> any controller.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: aic7xxx: Check ahc->flags instead of ahc->features for AHC_SCB_BTT
      https://git.kernel.org/mkp/scsi/c/4fb8ae6b5c58

-- 
Martin K. Petersen
