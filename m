Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A54A606A33B
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfacNTk3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp9Kw6PRZz30FP;
	Tue, 15 Dec 2026 06:32:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::236" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797276724;
	cv=pass; b=j3Y7mpgQ1PgA7Q1V6eu9gQqY79EJPLrAH7SThSvGR14/j4uy3nLKfb/PKMB9fdPDVBsJq2dxDj30ldRE52c8tIAS+KhjnA3XuNMxpq+ce8pnhlu9Jl0yWZ5vGylCIEQ2KC5Jhjg4haWRD5KDVPGHryJ+jMTMYhZ1fdVmTt08NLT2Q1+OIIqGh8NXtr83n5uvzQJGhXCkU9ANBQFH9cugaFsr5j8sV2j82Kos/kE+J81X3yY7wcA0ldk27n2TH5RIb7cvjVPN+AyKMkj0bKYEmj1776nEP3CBrLEzN9s1Y3P6eDuy2DQHNV762QPn1sGZIHR3Ubz7ETyv3ZIDOwkzYg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797276724; c=relaxed/relaxed;
	bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=fdkAfNPb7Eg1z2Zv1YZN/QHGLV8E6VzOnsQ8R4t2nosuJEgMwQ4d7AmIF6nkpFwlvg7SqrPmqAU4CByNURsmG1qFa3239PjuHY6/ee0j0sAJTznjMz1hMsorHz6rBLjFer+VPZFurjaTgg8yjMxGf0XiZFujmTb0sH/iSHatlfSnayonGawobL7qisewHwCXrKyLetoJ1pTYwO4zqQa7r8oKLooeq5JJsrIYn1QpFKtgyUL9UzU7rV98Ka/cj0NbXqU753/zRkg01kWVke9kd8dZJR00g3Mt5pkNZqsKkvHfMMxG4vwsLIcy8IPwyLcflOBa6tc39UNis0NBCOAf3g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfacNTk3; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::236; helo=mail-lj1-x236.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfacNTk3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::236; helo=mail-lj1-x236.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lj1-x236.google.com (mail-lj1-x236.google.com [IPv6:2a00:1450:4864:20::236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp9Kv44Wzz30FB
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 06:32:03 +1100 (AEDT)
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3b471f641e1so23028011fa.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 11:32:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276720; cv=none;
        d=google.com; s=arc-20260327;
        b=ePUWTHSxFOdToo1RThmSUbnEjhcLA4Mj3EP4pWCT9FSKUTv0YatToXQ2uzEJlPCkAM
         7O47BOXJnkr2PP50SOekhfWjZ3OXGWCE6g2GQxVtj2mr/ruQDsykjFCFbz9ox0AhN3uz
         q17a1qgMxtg7kgOKLMZ8w/jdvrDOviEYT0U/QTAsKqLqAjeKs6N5dm6BWDc7q+Uvsj8Q
         DQ7GT1PSpK/7mXPqac8klTdpaqZfuet/rkiwNjsRT2qX/QGRbaTzsVKWwfgNUDYX/dWc
         kkiNJ+9FGi/km79X8sKkHmikk1lP8w5NU2cGBKmIO/7IEaK5YEtXnNL9ssRT5h5FFo0A
         dUtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        fh=P9a2vRKncDQu5u9dPMQdWLy6cQmE2wfX3NMnd5ltgnQ=;
        b=UEKMhH57F3o6oXUTArfNFPkoHAI7tWvIUwX4C4MQBkeShmkdOljaaYV6VqpqBnFYan
         8EjM0nUEUwUaQjhgnspMVL7eDi+oMOz258mEWk5gefdJNrBIMF/FbtzxVcUqqLCoSbY5
         5nJUUORcJLE1tEz5F4zxIOsDwwG9y6qXC+PyD26W8SDEB/kFUVef7f69nk63uF3gS96c
         AWaafbX4AlD6cAVHaSjwoFIWzbC4f06peAgbp19zLnIpKw1Z0MF9oSa3P/2bgHErGVED
         VZcScSSRU8o1rez57kfOQNUT2+aE63emuCw4d0hsiZoiod25/jH1I7i5pydtICpOlZN1
         +knw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276720; x=1797881520; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        b=zfacNTk3WKcJqzX/QF5ZBqeF7LMQhmOnD3hzbIQ/MJLJ3S3eTt9MD4z65XfL3+kwYM
         +GrxeFDgl2wxhDB/ZZVY2ICaeDNrPr8StMB+H5yB6PKTP7OEKed9VDtc5Vw/PAzqjg6+
         Kf6DZRPMWS0loHg3cW0homvBDbkUSpRQNaBK3CTu2Und+TZEj3Hz0KQtHqeaWwInXj1Q
         yn3bh1HNQn704ZE/xFckxakcjlodzrvUE0ZV4wcggrg0tUc2z2FD4xvAnFjt02I8UbmZ
         27IVCmQRyVcUlTmMU8xWUk120blgRHW/bP3E7+Gup8KeH6r+bw4zzaNaM4Dw3Lj5ArSq
         OWMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276720; x=1797881520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ERcFoq1+UnXuw/3JW1lFB6yYWB7bNvro4gXL0Ss4Y8M=;
        b=tj9YUY1FZf0+1wlMmYxlk3CXCRlVzsKdXbu0edq+S/HTU6FISaQRa7UMwjt6s9SPdM
         IsOJFPMPPdbNCp1MJUX3svSiJLMIH47D1pb08tKqQwWJKTOSoY8xbpZg4jarsYwKp+hf
         Fxk2iDcPpib4Fs29umOw8onmMHMuD22e91YBfD8uCYk9EFe86jMOeKiTSzqb5hSPQEVA
         tx0N88VeuZJsiciWp3AVE5Z6KmgUF5kVpHaM3Vr2yOt7K3OgmVesXmC0LJBFA2igI9zc
         DeIVO96QoAJVN7fiiVKOMlC/QiQyN05JmdiylTL2KwdRrcoR/5/KbKdh3HWb9jBukbL3
         gdeQ==
X-Forwarded-Encrypted: i=1; AL+hErGpakFBa8+WxKdIsRZ80SZieSSEBZdkNpKVtEqZA/ztlL+zmtNfssH3dBeMXLHZgy1Dt3mp4fTWRFMzuwI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uE7Phy0DdosqaWQIBLtDSxip7ZWV/LotREhCijKZFDHBuxahfzM
	uaQBmRFb+DSCn27FvYbSL8gyNhvPFNsUMrpY0TZnPRMtbqeznHXmAb6x3VL0McCBs3Yt2edf2zH
	PgM5TpY+lkCA3Qa8tQvK8ldB4wen6frI=
X-Gm-Gg: AZFdTZeS3Os6mj5gi1n2jvYsp3Gr8HXjSmKuq1PC3PQDVyMECfXoaSkDsPsIHR1bkgl
	Sj29faXAptc67nlbIEicVJUDaIBYPD1saA38cT146/1PHdHe7TDTMcWbkXPsmHMKPomgHFR+dxl
	5kJaPFVoGoufHrSSZZAhHqGgd32bN5cPe6Jhbh0Q2wXmenj4rYTisWRqn7u5okAxHzcAo/HdB4w
	t6ureatmtf9pM2tb4miSSou/H80CMHEIJdW78kp6LH3XKrEwvxSv7IhqAtApXF6IuttlJmdAW9k
	DFdtw0mP1o+J22NjqZl7EVrWQlkabcnYFOTnbAO97KZxZm+myB/f51xmpCW4FLDgGZIWw0Sfa+v
	XuC5dSxZkbQO6XpWBrXtzBt3PYmpUwH6mpTuAvtgYcxGpnUA1Npz2u99oNb4Vb4LtTiwXpYmR+v
	/woGQ6JBWTUe6HhfBRPel7h1ZbDcIBe8kxrXvHLR2oO34yPoCc7/Xa343u7LnBDCuzI5tR
X-Received: by 2002:a05:651c:3127:b0:3ab:2d74:720 with SMTP id
 38308e7fff4ca-3b4c294ded5mr17501121fa.19.1797276719851; Mon, 14 Dec 2026
 11:31:59 -0800 (PST)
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
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-5-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-5-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:31:47 -0500
X-Gm-Features: Aa3M54rNh4UJ0nX4avBprwS3hzauA_Nd3F05uuX6drfkAh4ltGK6DJ0JE_-p6UI
Message-ID: <CAEdQ38HTisdw0RJOPzLNP+9fWwZH2J3ZqWBy7O8eaGK7WGAkHQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] cacheinfo: Support higher level split caches
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 5:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> Provide support for higher split level caches. Cache the level info of
> leave when traversing and get the next firmware node when level doesn't

s/leave/leaf/

It would help to say why existing users are unaffected: they have at
most one leaf per level above L1, so advancing when the level changes
and advancing when the level is not 1 move to the next node on the same
leaves.

The iMac G4 I tested on has no l2-cache node at all, so I couldn't
exercise this, and I don't know whether any PowerMac actually describes
a split L2.

