Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597826;
	b=FHBgPhAgZBCUUvqDSTwjEJwpKRKCSyLWpqnGir8sb1VolC/7UH3TdTVRlo7GT+3/W17k
	 pkBBf6IyZleK11oJMW/giv8FKSU9gG/As+6knSBxwTv1uvYrndfjqLj8X0unVBRiF1wpI
	 anPgqoUdcjWwAZwBJR3LNlGJlgAcOPmTSfwI6tjwQ1wbv/az4xww1I4ueh5co43aXmzII
	 y3UnwOheOQY2uVJv2+JGZ0jgvS2YM0Nc0an2JLXQaBbwgWRPJ9VqgZY0E95H61iAMs0RC
	 8O8FUaDh23lDAjDFv56jeZwIGyniXshIBa73jHJXqbnXNLEhajOdCm//ip1JpPRIgng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mfAB3hE6FWqk3uB4CRbgUbR8ZWVJ12pNX3kRYKxP+IE=;
	b=S6KShgYKQ7HD4KeUxg7Wc3xK+3/MiZKt6uV9KOlYO7bBOGAgVQXvgpVvTM+rVlPReIpi
	 0X3yvUkXumsrKTqustA+QE3T322lNRwJ8KyF/jH4NLj3MJa0H70oQwlDY3/xqq9eNv8Kd
	 Tz6Ik4WAoGe8CzVxfNCqmHB/Kr8F8eGg67VmHJX8guxa8D7iWoCO8L4vt73lWaoQ4g9aZ
	 spbUX81LdYCfOr736DcSLQarajJTjh7fH5Oy5PuAKfl5+RsbGBHoCM7UVI/QAW6t8X4on
	 E8THJeNOh2aT752v53oC235T6Cg/9aeoVjDtqjwO9MGVqELg2lB+EEqQjH5HyUb/4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqZ1Tkh9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CF9606A686;
	Fri, 18 Dec 2026 12:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqZ1Tkh9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07ACB1F000D9;
	Fri, 18 Dec 2026 12:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597826;
	bh=mfAB3hE6FWqk3uB4CRbgUbR8ZWVJ12pNX3kRYKxP+IE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HqZ1Tkh9E6uDp/ZZVQEzFEPAFBo5vsKp6tG/sVoW2xfzg+t4NvZOqK0LkUrSrSP0D
	 9Gclf7bRNisJXotF2kWwI2Y8wpPGJWY+XBCDhsEq2KKMUnCSUwRO2ysLKNzcC1qyMt
	 3kuv+y5DUCOgvcX0FYcqr4Ja2xjFTKXSLHuBltF807Ufg3TOySUFUf9Ur1si3R7DoO
	 /DWKVoJSWys0KWDqsc7QZl8h1Qzkv2Q46pEdY9sUbBxYNQpHfPpXEB+KOthNMxFTv5
	 0vJ+6S6nZSPrvZHdjFwucYAUGzsWmw9eHTHkZfVBAXXa2TdkW1PqEBq0qbSmLdZg6Y
	 fG+UxxILTBc+A==
Message-ID: <sashiko-outbox-277650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] scsi: target: xcopy: Honour write protection of
 the destination LUN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sujal Tuladhar" <sujaltuladhar1231@gmail.com>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <20261218120334.45074-3-sujaltuladhar1231@gmail.com>
References: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
 <20261218120334.45074-3-sujaltuladhar1231@gmail.com>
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
Date: Fri, 18 Dec 2026 12:43:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: target: xcopy: RCU race on deve->lun_access_ro during
  LUN unmap
--

commit f7f662765e8a2b2dd12f91f27999015687f41995
Author: Sujal Tuladhar <sujaltuladhar1231@gmail.com>

scsi: target: xcopy: Honour write protection of the destination LUN

This patch checks deve->lun_access_ro when looking up the destination
device in target_xcopy_locate_se_dev_e4() so XCOPY fails with
TCM_WRITE_PROTECTED on read-only mappings, and rejects XCOPY commands
with a non-data-out buffer in spc_parse_cdb().

> diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_c=
ore_xcopy.c
> index f5024672114da..e3f213b532eac 100644
> --- a/drivers/target/target_core_xcopy.c
> +++ b/drivers/target/target_core_xcopy.c

[ ... ]

> @@ -94,14 +96,23 @@ static int target_xcopy_locate_se_dev_e4(struct se_se=
ssion *sess,
> =20
>  		rc =3D target_xcopy_locate_se_dev_e4_iter(this_dev, dev_wwn);
>  		if (rc) {
> -			if (percpu_ref_tryget_live(&this_lun->lun_ref))
> +			/* It may also be mapped read-write through another LUN. */
> +			if (write && deve->lun_access_ro) {
> +				write_protected =3D true;
> +				continue;
> +			}
> +			if (percpu_ref_tryget_live(&this_lun->lun_ref)) {
>  				found_dev =3D this_dev;
> -			break;
> +				break;
> +			}
>  		}
>  	}

[Severity: Medium]
Can this check on deve->lun_access_ro race with concurrent MappedLUN ACL
removal and allow writes to a read-only destination LUN?

CPU0                                CPU1
target_xcopy_locate_se_dev_e4()
  rcu_read_lock()
  /* visits read-only deve */
                                    core_dev_del_initiator_node_lun_acl()
                                      core_disable_device_list_for_node()
                                        hlist_del_rcu(&orig->link)
                                        orig->lun_access_ro =3D false
  if (write && deve->lun_access_ro)  <-- reads false
  percpu_ref_tryget_live(&this_lun->lun_ref)
                                        call_rcu(&orig->rcu_head, ...)

core_disable_device_list_for_node() clears orig->lun_access_ro before
call_rcu(), while this_lun->lun_ref remains live during MappedLUN ACL
removal.  CPU0 then acquires lun_ref and proceeds to issue WRITE(16)
commands to the read-only destination.

Under CONFIG_KCSAN, this unmarked read under rcu_read_lock() also causes
a data race with the unmarked writes to deve->lun_access_ro under
nacl->lun_entry_mutex in core_update_device_list_access() and
core_disable_device_list_for_node().

Dropping the pre-RCU orig->lun_access_ro =3D false clear in
core_disable_device_list_for_node() and pairing READ_ONCE()/WRITE_ONCE()
on deve->lun_access_ro would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218120334.4507=
4-1-sujaltuladhar1231@gmail.com?part=3D3
