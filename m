Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944030;
	b=MNfg70Tfg6MhpEG3x4z5lougaBYohLvs1u5+w9pWlcm31hndflp8WC/nCX8c1ADqvEkv
	 w2NbKGo0bEbtq6DGmpkIQhniOwKTNFlIAiad3qQbneSWy2mQ+dsjRrPGA3FeaUVlIMQ5c
	 wrYECFDoMcOWKX05fUlAeiNoEweej1wKyWX87KBA/sd5TN0eEdU1am9mddUGQDmBTuC8T
	 MS++PinRYyxQc6X1ma90KGTtMRJPBZl5GPXH97nahgjsIwIuMUcbqsuNqSGhye1UEip7H
	 absMtv0FLDI5c0vi7R7qCbWob4Z9ktE3EEHCY0eIl8BP1G04rC7I+CX8G2ie7s7aw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944030;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=mMX509ysqWKYHpzNMcxUrLzNdYJgD0KmWjxuWXkXdMU=;
	b=OubWlq85CmR/iJvNoYgQTNUEf8qOn4qlmHu7m34YC3QxzPK8wf2tNZN8azllkIett+7h
	 I3OtdcPASfPFE2GcL96d+Mh5a4tnmDu8ahuTIaGtJWbvYQq2z45XLBmPDXg+L5G7Dntpf
	 kll7fVGttmPu2LaYqmiUsb5NwRocHHCMbRsXMmvE4MX2Ro05oEsjQZZaLTy/q94Wi/OBI
	 rhV39uVa/oPQg2u5apIbAkE47I3VAPV4cdbknw2zXUSlPKbzeyMhUaXZf6OZh+HI12FtI
	 XKFTVzVdVTi1VF/2kQW3LNO2+1dfq+hNm/Jv+ELnIfAo5ddykSJmwHps8vxTX0ETHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=A5QQGu15;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E24606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E24606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=A5QQGu15
DKIM2-Signature:  i=1; m=1; t=1797944027;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LXNjc2lAdmdlci5rZXJuZWwub3JnPg==;
 d=web.de;
 s=s29768273:rsa-sha256:JvkV/dWNR51iWGt2I2HIHg6JD6RD
   WPS+WyD7E2fKFkgN6DtxgnW6zXUF2+OkcfBDhpoTV7t2g0ewXgkYZBizgQGvNLDVtilnyRgHF06
   +Sm1MKWJnUvPHPQXT4IJLzUkXUz+apAGqfsAQh5ClJ1b2vFc2G3tkZkIYt50CHD4gU7t72sMXr9
   n4ph8GqYzEjlUQwar2GXrUDLlYxOuQ1vsoy8pcz1O9DJkhzenyQE4cDE7XgN30QyEY8oqZe9dlG
   yxGzZgm596iw054jZg0aGyM6ZMTauxFFcNQBJOXZofB5hdPJPgUOyFfuOL8gvoijGxKzcoq3OAs
   XkCq1GolXVicsg==;
Message-Instance:  m=1;
 h=sha256:
   77TJaTpBSxNTUtNDaMTJ7ihYXVmyB0/EpX8xGbYjiAY=:
   jNP/0li2Ui3QubGrmSeu0moR2Nq73j7MRF8UtFQ8JdE=,
  sha512:
   fxnoKmzNKFrIxO+8DdLhZJ4M45IUgVM2TfHYI6jKgciLSXd2rv4vFYzQL7w/hxQO8It3QTvNGSRapDYtp5XUzQ==:
   iGLuXN/uP23gEKKEFSax7CzE5reQRXLO9Da/wfEFl1sL9qV6TSyydaqXPF7jA+g1viqi61XDME1feq+IpMM50Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797943970; x=1798548770; i=markus.elfring@web.de;
	bh=mMX509ysqWKYHpzNMcxUrLzNdYJgD0KmWjxuWXkXdMU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=A5QQGu15LxHr2ug42cATIJJTokYyyanSR8+SY02UcvoAjiOyzGX4ySt5TCvtUFJg
	 LlG7cfi5+nSSZRoMakcC2fcR/HD8IU+hZp4DapTBHZ2HoV9AZHL+uFqnSVyMgObPd
	 dZIhTUeBqvt81e1uXd1VNvTyf/qgy7cUBioEEwnu058FgiN1mPCPRrcLjr4qaQLLC
	 fL5daOmvzg9BPNKex+baKEc7wVH4xHzVxMpeBMKNxlurOxHhpGYDhnvmYZUxdqOr6
	 5ZxP8OgERCHSonUhH/UZYHxvi6CrDBrB2aIuvbONkHrIiIinGYp/VgQb+7UHtCkgf
	 ObF53AgwSZYIf6O+5w==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MF2ke-1xZLWE1nhI-00FqAq; Tue, 22
 Dec 2026 13:52:50 +0100
Message-ID: <71ede451-993f-4bf2-8f5c-0abce0166ae5@web.de>
Date: Tue, 22 Dec 2026 13:52:44 +0100
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Brian Kao <powenkao@google.com>, linux-scsi@vger.kernel.org,
 Alim Akhtar <alim.akhtar@samsung.com>, Avri Altman
 <Avri.Altman@sandisk.com>, Bart Van Assche <bvanassche@acm.org>,
 Bean Huo <beanhuo@micron.com>, Can Guo <can.guo@oss.qualcomm.com>,
 Chanwoo Lee <cw9316.lee@samsung.com>,
 Hyeoncheol Jeong <hyenc.jeong@samsung.com>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 John Garry <john.garry@linux.dev>, "Martin K. Petersen" <mkp@kernel.org>,
 Peter Wang <peter.wang@mediatek.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Randall Huang <huangrandall@google.com>,
 Stanley Chu <stanley.chu@mediatek.com>, Stanley Jhu <stanleyjhu@google.com>,
 Konstantin Vyshetsky <vkon@google.com>
Cc: stable@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
References: <20261222122110.689729-7-powenkao@google.com>
Subject: Re: [PATCH v2 6/9] scsi: ufs: core: Stop EH work during
 ufshcd_remove()
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261222122110.689729-7-powenkao@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:XoB8y/JJH+Bb1H4p2E1RmaxXAF/Jt3hEh30bzcaYqaqQikZkZeL
 mIZCeARSKhOzz4kJEX7LyuSXzaSI8Ru6U3p8UJGWUdywOcMYGSGJfLL9KedJ1ucTCn631wu
 ooBQSJyWCHgOlaSCUW4z/UrHpdETXyc2s8G3Yr4sD4QAoigfOMopkgkRPmhTbBRWApHr7+v
 9ZsR9ac80A98rtU6KOHAA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:rH+EtQ2Xpxc=;9LqFXeYgLnXo86sh/3IVz5qAUvy
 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

=E2=80=A6
> +++ b/drivers/ufs/core/ufshcd.c
=E2=80=A6
> @@ -11052,6 +11054,23 @@ static void ufshcd_wl_shutdown(struct scsi_devi=
ce *sdev)
>   */
>  void ufshcd_remove(struct ufs_hba *hba)
>  {
> +	spin_lock_irq(&hba->host->host_lock);
> +	WRITE_ONCE(hba->shutting_down, true);
> +	spin_unlock_irq(&hba->host->host_lock);
> +	cancel_work_sync(&hba->eh_work);
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(spinlock_irq, &hba->host->host_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h#=
L620-L622

Regards,
Markus
