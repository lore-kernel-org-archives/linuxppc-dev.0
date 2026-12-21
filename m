Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295AD606A332
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 11:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtG963Lh0z2yRZ;
	Mon, 21 Dec 2026 22:23:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797852218;
	cv=none; b=m0jL1I74sHfn2mq+UKeCiG6HXsYDE1/kSh+kxcJo+OKJEhnQcmmjM6kuwNhabSQNJvzvDXkTZO5TLz+QIJmpaX5Y8Y25+lg4bGK8naPlZxNgGVzeK7qWHbLNG1toRMxh2teCb/GRfWOwSL9C+oFJD5E8Pk4lYYNLGI4xONx5StZFiCIih/4n9tZv7FYRrkGQCUFs0Cd1jy5RoLXO+6aAOhUI/EzO6HycSZu53tzc/cBM+PsQZ0Ja+xBbII0nV9Dyl8D/KyaiNEKfSyscwe+BGdSbLWTUW6wdlTfy3BdmLaAlMt9lUN7WVDkyd45LwDS0o5kHtUHd1WTxrwIpPAIZMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797852218; c=relaxed/relaxed;
	bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=V2E2b2ytSQ6VlcRPmeBgzm3fBeJv/gOYBADp7Kem8vjGWwDcASveBW3bn/tBBSgbAbcCGh6VxVT3rjgXcYqFzVdY5FglHWaZppiChq0853yWOj0uUywovvHDSShiwTeKYPRq030P/kGiGjWcaykGhswv1TkqwssxXou82+CKuIPUyQ4sBO8I3MhBcgSoa1G32ECowHTcekz8JcP1j7NeofCW+e9xs6a4o+WMk5FPqypJuPoaYgjk3d6aa7K+yBWRXyIML8GdIdTP1T0p9W/tEgAB03Z7YJP4CFJgHsXhbh/7yikvFGduX8PlL76M3jI/y/2ri/LHQAl6wpl2/D4KUw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com; dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef; dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef; dkim-atps=neutral; spf=pass (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=jhladky@redhat.com; receiver=lists.ozlabs.org) smtp.mailfrom=redhat.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BYiSG3ef;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=redhat.com (client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=jhladky@redhat.com; receiver=lists.ozlabs.org)
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtG951cmmz2yQn
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 22:23:35 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797852212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
	b=BYiSG3efmPvNYJVvFzDZcpcx/XVOFS/xlKx564sI8ZA2mgjkn4gvzLoI+Fde5WhBtIyz9r
	W8nqCVlqeD6avh9UxQYzX+/7n0Y1JIgkQwj98ZTyCYMJWmYurE0kL6/nsTn4Qi49uxwLJ6
	S6Uznow1ff/yFioA1E2PWNTtwpX8KW4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797852212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
	b=BYiSG3efmPvNYJVvFzDZcpcx/XVOFS/xlKx564sI8ZA2mgjkn4gvzLoI+Fde5WhBtIyz9r
	W8nqCVlqeD6avh9UxQYzX+/7n0Y1JIgkQwj98ZTyCYMJWmYurE0kL6/nsTn4Qi49uxwLJ6
	S6Uznow1ff/yFioA1E2PWNTtwpX8KW4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797852212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
	b=BYiSG3efmPvNYJVvFzDZcpcx/XVOFS/xlKx564sI8ZA2mgjkn4gvzLoI+Fde5WhBtIyz9r
	W8nqCVlqeD6avh9UxQYzX+/7n0Y1JIgkQwj98ZTyCYMJWmYurE0kL6/nsTn4Qi49uxwLJ6
	S6Uznow1ff/yFioA1E2PWNTtwpX8KW4=
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-194-idBPQLkOMA-iXJfm1ud6bQ-1; Mon, 21 Dec 2026 11:23:29 +0000
X-MC-Unique: idBPQLkOMA-iXJfm1ud6bQ-1
X-Mimecast-MFC-AGG-ID: idBPQLkOMA-iXJfm1ud6bQ_1797852209
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1dabc0cceso1880713e0c.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 03:23:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852209; x=1798457009;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MBizA7uDR2CkIfaZMNXrpM85DPp3i7VWfr7fFxssJaM=;
        b=NdCNgSHhBQuZ7SM+xFqodxJe+QcAU4IkZbWYHEuY/VgtQsok5yvu9bjlAPRIWNvZK1
         tc7H+iNhqbhEYPCr9iSrn2dZ3/EMBIq/7pUf+tvyyejbvYLx9wElW2XSR5hPl/xsq/al
         bHamU47yt+DxH07lT/gBp2UP9JKIpxAlLtoTp/pYK0VN9Nj7je1CeuFloBq9/9XBpriF
         z/7HrHR633ySd2BDGyWF9qYcloQQnSOoRhtyqThlHqjbxiN2sxJ+F+mYlAHo8B79UYd8
         u7+6y0oL07Id4QRND95u40vO+yEA3a/vJmH1iHWQYwfhJsLX9krDu8fWi7/d+7dbJ6q5
         6vdw==
X-Forwarded-Encrypted: i=1; AL+hErFSundAITTKv9NkWlD2RKw/q+NeT7qfwLDf0FpMsTPAmL4CjvBLKGEHUBjiFMtWGwJNZv8eT+LtW/2Qr8U=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHYUYllYo1GOqLOTXrskOO+PMWnkgnu36LvL0K0gePLOOZFZcKs
	ye1AtaYxUhiDL00qMNOenVkxMjSOChTkTUJByxJKei+3PvdqUlCd6zeY5uu/wm6XBZqOX0BufeI
	7E2M2EnjksWNtrMRHRkcGLoFhU2s0g/+dDE/rWpPg90+Ba+rmhS/IL1/131EVopjwqjxqEAcPKR
	baX1yLl+9Go/WhbyHUj775FbHlbz8ZsrfItMvANbOcZQ==
X-Gm-Gg: AZFdTZdtXptqRMIhkb0haQ7d7vhHaWGVUpXwnLx0c+jLkR5cIIRg3xGpE3ni+n7QypR
	KGAWc3y6oDqKhd89WTLbQzc82gCf7jNa8L07Fr16rAN2Rp5YzPWP2fGrI7MzyL0BwKoke8KVDc7
	fMmqoi4wDiEabnsEiURjpv1AcNdxCKsdDU8JUVrUzkvX3gMyiPWouOtzuI2I9KvqCCpw8=
X-Received: by 2002:a05:6122:330e:b0:5f1:a6df:44a6 with SMTP id 71dfb90a1353d-5f1d896c7admr2124285e0c.17.1797852209155;
        Mon, 21 Dec 2026 03:23:29 -0800 (PST)
X-Received: by 2002:a05:6122:330e:b0:5f1:a6df:44a6 with SMTP id
 71dfb90a1353d-5f1d896c7admr2124258e0c.17.1797852208634; Mon, 21 Dec 2026
 03:23:28 -0800 (PST)
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <CAE4VaGD_J1Dqkg-Z4B7mko1yB9GsPmSN+GemKxvOHPwmNBqfmA@mail.gmail.com> <def64c7d-2dfd-4d06-a952-e0537355b46b@linux.ibm.com>
In-Reply-To: <def64c7d-2dfd-4d06-a952-e0537355b46b@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 21 Dec 2026 12:23:16 +0100
X-Gm-Features: Aa3M54pGc-VP-iCsphSubGy7M3oDp0TEttSlFe7hcsthRGpwTeulmJpRxNNQepo
Message-ID: <CAE4VaGDCkEzvQP5FqUcRjDt+fbJtgVe6SKZD5OR83ZO4gEN3Kg@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] cacheinfo, powerpc, sched: Move powerpc to generic cacheinfo
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, blum@kernel.org, mattst88@gmail.com, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vbIlhtjdBWNLeh-HNbN0iGTpOaE6ePhPz-AhT4B5r-c_1797852209
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shrikanth,

On Mon, Dec 21, 2026 at 5:58=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> It could skiboot missing the corresponding entry or it is absent HW wise.
>
> will look into it post the series.
A data point for when you get to it: on the IC922 the device tree has
no line or block size for L2 and L3. The cache nodes
(l2-cache@20000000, l3-cache@30000000) carry only cache-unified,
d/i-cache-size (512 KiB and 10 MiB) and d/i-cache-sets (8), while the
CPU node has d-cache-block-size =3D 128 for L1. So the associativity
cannot be derived for L2/L3: the old powerpc code did not create the
file in that case, the generic code shows 0.

Collected with skiboot v6.5.3-35-g1851b2a06-p6584b0f on two identical
IC922s: the device tree and the generic-cacheinfo sysfs on a RHEL 9
kernel (5.14.0-774) with your v4 series backported, the old sysfs on a
stock RHEL 9 kernel (5.14.0-780.el9).

Happy holidays!

Jirka


