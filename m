Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306138;
	b=TCFb40fvQiDMUKc+vBVOTN2cojRSUKIk398aDQwp6FxciU6Q8eefu3zuVznKmxvbD1JT
	 qYvF4r9uSydwf2ko2qg0kntpzdAgTvw9gGkO70NpV4TzGCXj2e+XvAyHJDBdvQ9JHoDUV
	 Ql/7zJraTDU8HgOUEAxydIOYMxqGEnPYI4Uiul1X99FCbdtZcKCAtFioBkSY4UdrMCYha
	 zjxzdf44z7jb4TzYtANQf3p3TGZBttaRn4ILMdSPbWClg+y+OugwG/OV3Cw/ELYqPbPOU
	 rFLzMjGDgND6JdAaBETsg8xxTx0xiHmzoSGOUJLFAxH2Z4/mBvy+0X45DZG35DLJE1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306138;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=rHXGdFXmHkV+ZZhUbHQtDGQjZua2eqNXRzvElXLVS34=;
	b=mUuP7WZlo1MM3iP9AiOgLePPBjW31t9hbaodaGNgJu6bPVdRpNTV43WRYdzWkKbgqcGI
	 XhcQr3hXzf+F1FR/DKdHiSSJfFsnYNDXS01ymTQ0svpIPFFaVI8i0DVk7Cr8oNeS04/PT
	 e/A7KnuiW9+NgTwF7Nxxh8IYv0tCepS2l9bdD3QGk/Afxsrg2JzzhvhbRgw+pUs0eDoER
	 1mb1d7xCNcgF+wUigfM7Hhx3JP5O+ZorqsoHApsykhl9t/STCel/qKyTQLyxfO3sY4HSe
	 z1wI/VKi8oF/K2QMUdkAGOzJCscH9UhzKt9O848R38gGE4pl0y0ElPd3FNPCOBnbD2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVlaXh6U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4345B606A31D;
	Tue, 15 Dec 2026 03:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVlaXh6U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821D31F00936;
	Tue, 15 Dec 2026 03:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306137;
	bh=rHXGdFXmHkV+ZZhUbHQtDGQjZua2eqNXRzvElXLVS34=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=UVlaXh6U+Hzwlmy+w9fRYbToazdqH2k1WjYUvbEncBd9z1yZGRknilZnPWxXFS8mM
	 Ufpv2bhjFnSXtLm9CcedXaVJ+9x1Vmxcq+DaGj1efCaCGY1JmGqcIU5IqRQnIA6Oke
	 Fs8LPrnmynGnASYW75g7IGrVxBNZddns6Zwwu02814RHK2Zoqm3aLqeVZkYUNLxZEM
	 feMY8nFp5D+l2n7jDxOypKkIz4N0Pmc7YXMiX1Dt4luNNsHaI/MwEXGau5cVDITsS4
	 oIaeZRxiIByUAQNeLEV6QrV9/88hc+LKf2uKhnoR3XhQR9jxJFgjatx8okkpjMmlGj
	 dPrjOZLMw6PUQ==
To: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Cc: <James.Bottomley@HansenPartnership.com>,  <mkp@kernel.org>,
  <linux-scsi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <Kai.Makisara@kolumbus.fi>,  <jmeneghi@redhat.com>
Subject: Re: [PATCH] scsi: scsi_debug: check device type for leaf commands
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261210112830.87485-1-zhaogongyi@bytedance.com>
Message-ID: <yq1ik0v5hzn.fsf@mail.kernel.org>
References: <20261210112830.87485-1-zhaogongyi@bytedance.com>
Date: Mon, 14 Dec 2026 22:42:16 -0500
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


Zhao,

> scsi_debug_queuecommand() checks the device-type mask for opcodes with
> attached definitions, but skips it for leaf entries. A FORMAT MEDIUM
> command sent to a disk therefore reaches partition_tape() with a NULL
> tape_blocks[0] pointer:
>
>   scsi_debug_queuecommand() -> resp_format_medium() -> partition_tape()
>
> Check the mask for leaf entries and return INVALID OPCODE when it does
> not match the device type. This also covers other device-specific leaf
> commands.

From the review pipeline:

The new device-type check makes emulated tape drives reject LOG SENSE
with INVALID COMMAND OPERATION CODE. Before your change, the handler
returned the supported log pages.

-- 
Martin K. Petersen
