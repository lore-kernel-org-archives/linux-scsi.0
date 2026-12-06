Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579540;
	b=4AcXjNRAAXyDPuQ6KRNVmCHLOzxAOk2ePnDvgV+bENVDsJqkhW8ZVj1TgYegdaYV/qaS
	 Uv27c5FQHloRXPfaL7eeQcwA4s1SeBDfNazZ9yjGr+vZFfDg6JHhY4RLuuqKaYAoQpXfz
	 ituRccEanVscLkDlYPE34aKmg8fn4kkhiyKyqNuHZNfyxIh2lSUsixpJe8UGD9lkKyw4T
	 YtIFCPYZKA6auxdEe4YijqEhno1Jyi8vqayfwTwUppkV7AOVVha7lH2GvB9fCDYjRNG6g
	 Lnp0WltffMJKWZStuJs8E+S7xE869ok583ut4lWqhOX9G15xRPAjzIIPSMogu3Nci3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579540;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BXGt/BIoKoAfebtt4+NOlstpwLBOidb7LG4RLZUEVFg=;
	b=5McPRS9OokkUTiatYIQuhw9/6HW79C5JW34Zu3d9xE4w3E+Ivaso9L7vCT8xrmpwaHfX
	 trdYfz6gg4jRlJTx3qgMu9UoZBrPB/BOp/MpYZvgGiDST4ntPArUV0mTM937BSJa1/HF1
	 APdsgK9rEysGh3PhwdGzoEW5kd+mH4WhhN1bx3OUA7s7spPM8ywNb5SdQg3Ue/LsVfHig
	 MZ0jMCNVWKQEqutZqvkVZWUAkIBPHwFNPqQen42TgDR+YDmhYOMXdi6xPBPFhUTmN+p3Z
	 /sc26yk0BmQI61YM/s/PzP9jCR+jAufUnjo74/O4Tqr8JFIeMBvsNm0DUCBBoDsETtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eGfUUmU3;
	arc=none smtp.remote-ip=91.218.175.199
Received: from mta0.migadu.com (out-199.mta0.migadu.com [91.218.175.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA12606A322
	for <linux-scsi@vger.kernel.org>; Sun,  6 Dec 2026 17:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eGfUUmU3
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZAwN8Xe7tC0EPp3qbJMJJjoVPz0ldtQCvdOjPr3J4U0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796579537; v=1; x=1797184337;
 b=eGfUUmU3szNVF23MgKpytD3dGZB+jIARaFM6ilAUSrJhXoziL7E+jhmJyJAOXtZ5bDNYZEYm
 cp/pHQzinWeRD8dAaSXDucS45tkCgtxkVL+t5tY2QGzfmLqgPG2WjYMRUjI6p0YI/Ox8SEmNOMg
 qnaaNQbOTCKQYMO3DitmmciU=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id c9f63e14dcb41b22;
	Sun, 06 Dec 2026 17:52:17 +0000
X-Mizu-Trace-ID: c9f63e14dcb41b22
X-Migadu-Flow: FLOW_OUT
Message-ID: <57e2c5d5-4166-4dc9-b30c-e9964246b52f@linux.dev>
Date: Sun, 6 Dec 2026 17:52:12 +0000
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
Subject: Re: [PATCH v9 08/29] libmultipath: Add sysfs helpers
To: sashiko-reviews@lists.linux.dev, james.bottomley@hansenpartnership.com,
 mkp@kernel.org
Cc: hare@suse.com, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, snitzer@kernel.org, jmeneghi@redhat.com,
 bmarzins@redhat.com, dm-devel@lists.linux.dev, hch@lst.de,
 michael.christie@oracle.com
References: <20261108204733.557995-1-john.garry@linux.dev>
 <20261108204733.557995-9-john.garry@linux.dev>
 <sashiko-outbox-204044@kernel.org>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <sashiko-outbox-204044@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/8/26 21:02, sashiko-bot@kernel.org wrote:
>> +static void mpath_iopolicy_update(enum mpath_iopolicy_e *iopolicy,
>> +		int new)
>> +{
>> +	int old = READ_ONCE(*iopolicy);
>> +
>> +	if (old == new)
>> +		return;
>> +
>> +	WRITE_ONCE(*iopolicy, new);
>> +
>> +	pr_info("iopolicy changed from %s to %s\n",
>> +		mpath_iopolicy_names[old],
>> +		mpath_iopolicy_names[new]);
>> +}
>> +
>> +bool mpath_iopolicy_store(enum mpath_iopolicy_e *iopolicy, const char *buf)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < ARRAY_SIZE(mpath_iopolicy_names); i++) {
>> +		if (sysfs_streq(buf, mpath_iopolicy_names[i])) {
>> +			mpath_iopolicy_update(iopolicy, i);
>> +			return true;
>> +		}
>> +	}
>> +
>> +	return false;
>> +}
>> +EXPORT_SYMBOL_GPL(mpath_iopolicy_store);
> [Severity: Low]
> Can mpath_iopolicy_store() reuse mpath_iopolicy_parse(), and how can callers
> tell whether the policy actually changed?

Yeah, it should be possible to reuse that function with a bit of a rework.

scsi_mpath_device_iopolicy_store() returns 0 for an update, and an error 
code otherwise.

> 
> lib/multipath.c already defines mpath_iopolicy_parse() using
> __sysfs_match_string() to match against mpath_iopolicy_names[].  Also,
> because mpath_iopolicy_store() returns a bool that is true for any valid
> policy name even when old == new in mpath_iopolicy_update(), a sysfs store
> caller cannot both reject invalid strings with -EINVAL and avoid clearing
> cached paths and flushing requeue_work when the existing policy is written
> again.

