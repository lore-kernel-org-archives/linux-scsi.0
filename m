Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308065;
	b=eiBK8drxOxysTqg2Cw0XoIg1GmxRUx+rbpaLv0cOm9in4Bk57Iud+aIND6cbQs6MWo3h
	 agSBHWM2rf9Cs9a6k838EXixaXhsly4EM/q1pBYSY11db9tDYbZ30etFsdZdxzC3uFhdp
	 mt6dJXhad8pD6ihm/VxRq8+m16AX0r2BUWUyrP5uFYVjWjZbpO3LBgGKMWlKxte0I1Z9H
	 e23wboDkcD35xQ9dx8T6dcJMKW14fJ3tY2arRGs/Q3Oo73VJUEnkzx41W8FKLCPryRZNO
	 7E1dydyoTP5rZ8Cv1Esfypo0NWLdb0nceNIBqxEHDtWidwRDQMsm5Q/2/deuuuDTAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x+1RpVdsvnlLDwOuPgWhUVrMKD6igUi3AwvnTs17YXo=;
	b=vgFtHPMSy7LnrX2pVSqlGDzJoaZk7zQ/PTc6CSPTPfbm/3/rl2lPuJZMBk2sVAaIfuVP
	 grrxFRYx8SPbJN2IJ3LXNjLd3Glkeh2Evl8kQkb70UySJznieuBZMxrNLiKvQeCbzaWf+
	 C86/m/L3dfIfjrqDuIHw0a89JSBWocsah9a/pfTyBJaTGZZss4dM3khXMFSFKfPs75FSb
	 SiYClakBcrv2I7ZV4Tuh9622xWReT3Jq7N3o5JqjUgvCGXChg0I7sMa4DUfe78NuHdJy3
	 NTUZ8k8DGnVnVpKHY69N4Fp11iyQ8SXjDgnAB7/qrn5qV8qpOQ7MNnVoqnlkKgYlozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMnlUKeK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019B9606A6B4;
	Tue, 15 Dec 2026 04:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMnlUKeK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79D0F1F0156A;
	Tue, 15 Dec 2026 04:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308064;
	bh=x+1RpVdsvnlLDwOuPgWhUVrMKD6igUi3AwvnTs17YXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dMnlUKeKDAA6bNQpHCm1FRtPwP9YM5p0/TXU7uHE0xgSRK4fYoeTZvFbw3zMN67X3
	 OT3vcCkRAkbkTjE+LkNCHMu89DTyk9n+RZBce5a8v9FOZGEFyhb18CUmGCALV4Odc3
	 7UQ613gDW7BxjcSchUghMM2luKauNCTI/nBk5pIGYWx1gZREeE9Qm+jGhyf0fCQ0Vv
	 HVIz+jNmmVDwRRG/xqwC1pGL+zlMLJHYzb+sqpVpoDpBdYvZrcoJ9FlewWkFZME5C5
	 uAxl38n2lc0a9NGMNsjNWlp/KFBXp3xRzXXyU7f2j/W7CXX1nWAQXL3V/qDK3kHJ7I
	 s1ldWjCzznIPA==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: jgross@suse.com,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	sstabellini@kernel.org,
	oleksandr_tyshchenko@epam.com,
	xen-devel@lists.xenproject.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] xen/scsiback: disable the IRQ before draining in-flight requests
Date: Mon, 14 Dec 2026 23:14:01 -0500
Message-ID: <179730176510.1442515.15543527842933016437.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113110036.146860-1-yhlee@isslab.korea.ac.kr>
References: <20261113110036.146860-1-yhlee@isslab.korea.ac.kr>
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

On Fri, 13 Nov 2026 20:00:36 +0900, Yehyeong Lee wrote:

> scsiback_disconnect() drains the in-flight count before stopping the only
> thing that can raise it.  scsiback_cmd_exec() (xen-scsiback.c:426) runs in
> the backend's threaded IRQ handler, so a request can be admitted just after
> wait_event() has seen zero, and its response is written later from target
> core context by scsiback_send_response() (:347) - after the ring has been
> unmapped, and on the scsiback_remove() path (:1268-1280) after kfree(info).
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] xen/scsiback: disable the IRQ before draining in-flight requests
      https://git.kernel.org/mkp/scsi/c/be5dc10c36f4

-- 
Martin K. Petersen
