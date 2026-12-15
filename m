Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308056;
	b=bpvoiCzDhmIYaX0PSxFomdbOqCdI2MnL3cIx/41Kcz3Xrc9qN0Ad3J+wolGrvp2dP0ty
	 38fdzmcT8eak3b2qDKv9Bggsr6Ei3NBXx27g/Ph1QrM7xdGMvbuWw1+PxWRN2no57Uutj
	 LkOBxLFe95RvTI83iC+3hhnNyOs6WlrBeCux2ynmLgXTQADVFbfhkILyXazhONP9UrUmW
	 OKaI7C+axT6j0tZwAT9YyADfi9VVZnJpCfFtMeLhh3T+kZN8EttkukN/17H3obRIziPdw
	 TrC8dODieAqbZc0B8VVeghCzxJtcVBwpe1K3tRNUUVxD5ZNRyFXcIbCzcvpKTwoymcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mJbyq7KGWblrIMqq1VIQ3Vmv3LsGxwXvPRqOyeT2Z6w=;
	b=iWLxqmhA1lHLBS2nNJOF6TuCMHlSXd3WeRwh548dqmhAeRIUlYaGAbhKJLKMRnjKCRbV
	 jguevfpXElB6GGcK8lpvYdsh988auWC21oiCekcygpuv2RAfMx4gyyOtQMQRDHnMtL4Qq
	 ozs0KafH5l+2sFl6/OvTOGny57Xu3IiSVUO/C8i+0oVnNmykNZk8xVzGPmrZKD3sUIovQ
	 hgxymFgCeUEE8TnCMuiNMnZSwAiGVlnorl4ujirhkTWl2h/x8cQvDfo1CZdxabFOeyKRv
	 gWCElvIC/2DnqYU/Fj8CU2EzfaaaxWUva1FaiRrF3Exq2GF29UR9m4h7gd3G+j6yucg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCSm9aLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EF4606A336
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 04:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCSm9aLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E682D1F0156F;
	Tue, 15 Dec 2026 04:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308055;
	bh=mJbyq7KGWblrIMqq1VIQ3Vmv3LsGxwXvPRqOyeT2Z6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QCSm9aLZbZiSedjR0ET5ocPRhiZQ5UUzNKC8FXHE2JS1VujX4GJ9y6JdYtTmfwbq1
	 Aqe3IHU8Lzla0bRq+WZoRGu1WB3VOs/yDJnOsCUT46eP+ZTT6MqdRfjFp33k21ap0K
	 r0RvNBlrKw/X/PAkdh1qMck5WcVU7WGUhuIysdmMlkam3BJIWixnvLhk9Jwek+lzTh
	 uAya6Tg/79YrdR4w57vtfv0jouTqYCj8qrl9rQTJ7G200g1ua+/Rk1p4QoFsF2YrVp
	 Ty+94ULEYtT+az1b1e+SpnetrREarpwHdQtxn2zXsfwej5VZZFRKWi+kA3p/MfduW2
	 cs0V4+Rd4HtIg==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: "Martin K. Petersen" <mkp@kernel.org>,
	Nilesh Javali <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org,
	GR-FC-Storage-Upstream@marvell.com,
	emilne@redhat.com,
	jmeneghi@redhat.com,
	hare@suse.com
Subject: Re: [PATCH v2 00/13] scsi: qla2xxx: Misc. Bug fixes
Date: Mon, 14 Dec 2026 23:13:54 -0500
Message-ID: <179730176497.1442515.18321783360620921307.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261023101600.1431179-1-njavali@marvell.com>
References: <20261023101600.1431179-1-njavali@marvell.com>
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

On Fri, 23 Oct 2026 15:45:47 +0530, Nilesh Javali wrote:

> This series collects bug fixes and updates for the qla2xxx driver,
> addressing crashes, hard lockups, and races observed during virtual
> port (NPIV) teardown, async fabric scan, and BUS reset, along with
> 29xx-specific async event handling.
> 
> Changes in v2:
> - Drop "scsi: qla2xxx: Yield work_lock in fabric scan path".
> - Base vport delete (patch 08) returns -ENODEV instead of 0, so
>   fc_vport_terminate() does not free the fc_vport when the driver did
>   not tear the port down.
> - vport DPC (patch 10) skips a vport when VPORT_DELETE is set.
>   delete_progress is set only after disable, session deletion, and
>   NVMe teardown.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[01/13] scsi: qla2xxx: Update MAINTAINERS with new FC storage alias
        https://git.kernel.org/mkp/scsi/c/960b2b845aaa
[02/13] scsi: qla2xxx: Update few AENs for 29xx handling
        https://git.kernel.org/mkp/scsi/c/8124c35562da
[03/13] Revert "scsi: qla2xxx: Validate BSG request_len before reading vendor_cmd[]"
        https://git.kernel.org/mkp/scsi/c/77fab5e7dcbe
[04/13] scsi: qla2xxx: Wait for session deletion before full-login LIP
        https://git.kernel.org/mkp/scsi/c/5e630776ad7b
[05/13] scsi: qla2xxx: Fix double addition of fcport to gnl.fcport list
        https://git.kernel.org/mkp/scsi/c/ce95a64f06d0
[06/13] scsi: qla2xxx: Fix scan state machine race and IRQ-unsafe sp_unmap
        https://git.kernel.org/mkp/scsi/c/8eca023592e8
[07/13] scsi: qla2xxx: Skip vport DPC processing during vport deletion
        https://git.kernel.org/mkp/scsi/c/c22493df752a
[08/13] scsi: qla2xxx: Add validation check for base vport index during delete
        https://git.kernel.org/mkp/scsi/c/4dab92a1c338
[09/13] scsi: qla2xxx: Validate vport before deletion
        https://git.kernel.org/mkp/scsi/c/8dd0ba003002
[10/13] scsi: qla2xxx: Fix use-after-free races during vport deletion
        https://git.kernel.org/mkp/scsi/c/6efeebad338c
[11/13] scsi: qla2xxx: Re-acquire vport_slock and refresh tvp during vport DPC
        https://git.kernel.org/mkp/scsi/c/85f4829959b3
[12/13] scsi: qla2xxx: Fix purex IOCB copy size on non-29xx adapters
        https://git.kernel.org/mkp/scsi/c/2515a07b8673
[13/13] scsi: qla2xxx: Update version to 12.00.00.2610b1
        https://git.kernel.org/mkp/scsi/c/67679af0ef1c

-- 
Martin K. Petersen
