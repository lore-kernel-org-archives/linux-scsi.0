Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029071;
	b=XtnsSsasntdVQUgSZv/Tu/Q3cJhTW/CV4YmfgYCU8nlSwlGUVZqr8g2vCZ7TCz6UCwul
	 1WVSEawj681K++yGlzIkRttwwcyZh4YNHgUBVugdKdDvbIWJf2Yy6e8fWXc+QZxkBvpGP
	 U7CGVoYYra8+syA0RcbeJr2BpvCwXX+6dI4jmMsV4/RSUQIDIo1T/ueICI614MWabNC8j
	 pgbFnBicnIOaClTkE1kxWzUwyyjTyd+Tn3MthDF17OO/+SpS2rFg+Brj2R3+BNyZEXiVB
	 zy5TFdCFZPBXRaUaScE0NKhyAS0baLAaUbg2hcGC/MuSgbEtsa8c13fuKJgsKppGEng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ECsQE0jE+2IYLHV0LGTZQnvhXJf06LDlkQDjtFOzv3Y=;
	b=mWloiYTs/NhyBBJGyGeZokf3ZdNTWyVzteIobekQG25OACs15AwJeolEgfvJjLqMFBld
	 HmsE++HjGPRYYdmz0iTQKpTHL2lImkxJ9leHR5GLejNahSo+Ti4S+vER4/B5+TwMHbQIn
	 nZmjvSLH1+CAI0vj5akNOFAhzc+GOTheI3J89Ms4umZ/LuKVKHZPUPaYU/O0/t5NM4q7z
	 NjyivlBn1laZTyJCmYaN4Dhdhwjis3H07kpO1w73cwak8A9hFY7P0FStUwl2hzf0JWN77
	 MT3U/G9goTmhqpKwh4JSxQ6Pey4WoeHZ1gSGbvNXD1o1JM+LbvhQD5beeWN14f1/wGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBwnXMYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FD2606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBwnXMYq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD48B1F000D9;
	Wed, 23 Dec 2026 12:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029070;
	bh=ECsQE0jE+2IYLHV0LGTZQnvhXJf06LDlkQDjtFOzv3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KBwnXMYqHDE6lbKN7enl3scSvDy+hCeeuTptVs+jW2PLAlY+wOAI9vzTfng5XpRuR
	 t6Oo1MkJGwdrbBiXAbc0jxF68h84lZNu1KFYetFKX8M4FjuN4andtpGxw+lOh+VMgX
	 N4BMj20YqEpOKP4ro+h307G71bDYOjj9LSTJuc5prUuSCPxGNmia1TrCtuIno8I+5Z
	 JXieQFUrD8o3yHSU/slaXhm6SE1tuNJcQ8FFo48HFthztM/Hn2eE/DuzmyZHe5g/Rq
	 L/MimyVk7gANvNdY5lZS1DY8gZ9J8cc+Nul9YTDGynYgIJSMfKTq/SeU86OSNXBqfW
	 hemWlZPp4YNog==
Message-ID: <sashiko-outbox-286095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] scsi: esas2r: Free the firmware buffer in
 esas2r_kill_adapter()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Guo" <alexguo1023@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <179802821124.3369736.18416661069806693501@gmail.com>
References: <179802821124.3369736.18416661069806693501@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:31:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: esas2r: unlocked esas2r_free_fw_buffers() races with
  ioctls on teardown
--

commit d35ece12da0cf537dea6b695b7861e2b520c35ff
Author: Alex Guo <alexguo1023@gmail.com>

scsi: esas2r: Free the firmware buffer in esas2r_kill_adapter()

This patch exports free_fw_buffers() as esas2r_free_fw_buffers() and calls =
it
in esas2r_kill_adapter() after scsi_remove_host() to release a->firmware.da=
ta
if a partial firmware transfer left it allocated.

> diff --git a/drivers/scsi/esas2r/esas2r_init.c b/drivers/scsi/esas2r/esas=
2r_init.c
> index 0a35f19537680..09f477dfe924b 100644
> --- a/drivers/scsi/esas2r/esas2r_init.c
> +++ b/drivers/scsi/esas2r/esas2r_init.c
> @@ -630,6 +630,9 @@ void esas2r_kill_adapter(int i)
> =20
>  			scsi_remove_host(a->host);
> =20
> +			/* The sysfs files and SCSI devices are gone by now */
> +			esas2r_free_fw_buffers(a);
> +
>  			esas2r_log_dev(ESAS2R_LOG_INFO,
>  				       &(a->host->shost_gendev),
>  				       "scsi_host_put() called");

[Severity: High]
Can this unlocked esas2r_free_fw_buffers() call race with concurrent firmwa=
re
ioctls on a->firmware.data?

Neither esas2r_remove() nor esas2r_kill_adapter() removes
/proc/scsi/esas2r/ATTONode or unregisters the esas2r character device; those
are only torn down on module unload in esas2r_exit().

During a PCI unbind or hot-unplug, a local user can still issue
EXPRESS_IOCTL_RW_FIRMWARE on ATTONode with channel 0xFF.  In
esas2r_ioctl_buf(), channel 0xFF uses esas2r_proc_host->hostdata directly,
bypassing esas2r_adapters[], and enters esas2r_write_fw() or esas2r_read_fw=
().

Because no lock protects a->firmware.data across esas2r_kill_adapter(),
esas2r_write_fw(), and esas2r_read_fw(), teardown can race with an ioctl:

CPU0                              CPU1
esas2r_kill_adapter()
  scsi_remove_host(a->host)
                                  esas2r_proc_ioctl_buf()
                                    esas2r_ioctl_buf() /* ch 0xFF */
                                      esas2r_write_fw()
                                        ...
                                        esas2r_free_fw_buffers(a)
                                          if (a->firmware.data)
  esas2r_free_fw_buffers(a)
    if (a->firmware.data)
      dma_free_coherent(...)
                                            dma_free_coherent(...)
                                              <-- double free

Depending on timing, this can also cause a use-after-free or NULL pointer
dereference while the ioctl accesses a->firmware.data, or leak a newly
allocated buffer if allocate_fw_buffers() runs after teardown.

Synchronizing a->firmware.data accesses and blocking or draining firmware
ioctls before freeing the buffer would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179802821124.336973=
6.18416661069806693501@gmail.com?part=3D1
