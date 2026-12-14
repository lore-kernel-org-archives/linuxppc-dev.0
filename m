Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12B8606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kijD+e+J
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp9MP42qFz30Ng;
	Tue, 15 Dec 2026 06:33:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::12f" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797276801;
	cv=pass; b=kawD/TsxIxkIZVJXjG0SUUu+5k7xpyx+1FTKCn1pHWSh0gsGDV4txmQ1rNOO1+NbJGQ3U7ODuQnY7xqBz1Vw1fvjSOoZmmGMt5UyDhsqT9EDBIDnVCblVEM8ooCoRrJARer5kdAqBJSH0DAsd08tJHtD2o4mj7HzF9WDlL3Yftf8XsrI2Wv7usArovdy04hBXJK7PDEopyGdiwAk2fwfDOr0YT/sr1Q7s1r0cCok6SC/3YRxyrvFo7kPDuRtjQ6ss3nMAoW2cE+bkzqIcBjMQIRB/322cNcqnR9WKlkRL/Zf9bRQZXBcTd5xoclAzX1Hqd0z1hypT0Gf7y/M1kGa4g==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797276801; c=relaxed/relaxed;
	bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=hURCOGGZeyQWuQ+rzLWZhxpRm2b/2XMdTTUm5L3JZ+uaz0NtACgaDnpMy5lfhxbkCRBGGjxJeBFGSLvZsCmuCF9Z2UZMcpMBeeMK+8qT5J0lPMZozYnV5kvXxJU0lUz1dV8PAqnX78Ro1Gr6NwJBV07B7ZJitx3OtMWJE1aCP3J7tfqGHkfuC2dciAGICt4i0DXEZ7W9M/eSQXYMRZm9CMTodvq82XsNCFZ4Dc4lv4C59SM7hcUSzuaxqIct4liLPh+rmdLp62VXxh+mJ9+RdA5OyE2OtaExUgo67oDzn45bMt+YA2eaAbxLKv8cJqw5Lv13Gpl5CNyWzOhM6Waf9A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kijD+e+J; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::12f; helo=mail-lf1-x12f.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kijD+e+J;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::12f; helo=mail-lf1-x12f.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lf1-x12f.google.com (mail-lf1-x12f.google.com [IPv6:2a00:1450:4864:20::12f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp9MN3ZGJz30FP
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 06:33:20 +1100 (AEDT)
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5be4fea434bso377890e87.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 11:33:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276797; cv=none;
        d=google.com; s=arc-20260327;
        b=Q709fMckapJm+nbigUgAxAYiZ3w+7L963y3tWdSgO2UsbxBqRUnF0OCAea47AQah4P
         DjfUcS3obyTklVgRVIUZLYbx+ZAPS9ELeeAr4kMRkCj6eSLmwM6TWk8Cuk1OqsFDZRa0
         gL2P8S9gktjyp3wQFiRKd2YJpoKuvOFRyhu9gen6VGK5bUxcbEfeyzzClxm6XXTz5uq1
         HDELEL5NLXZkqSTrqPygKiONKugvj6/W/ZjA2bE0UV0iDCgL7el/K1uKps2ImfP/kwJw
         A5xsAg/73w+2mU+FNl5uUH0O6WHMUciYFkgFrjjkY/ZkN59Wbx4PIJw6cD7etc14flIE
         RdOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        fh=sEzfe1WwyxWMijq1tsvMB5IGvZfXQ4x/lWvXADWxJHo=;
        b=E2+vkMWcX0oh1RsldGfDQBLVJgpdZ9vwqq9h17T5IDWj8NzS1VsvIaNQdByGKio0EO
         g9jZvsiIefXInQjA8BxNTpqAHANKZX2Y5IrIU26Acd36k6rbfFae1pVGxpxDyFGExvuG
         S74ZBA/+Bk1gqdH2OA28SRHxd3hnYlNh9Xo47V+Ie3OXxvDE8efzdkxCUWrIPdI4zC3u
         cSJcVH1MSng/tGO6oDIf3qcoqsYpo1w9Y2B/UfhrSrCPIpXUlc9MMDAXg3Obo/3HLa9+
         LuIFincZMjnznxy9CPY/ItEk79uEkPTDs+0EmfGIJmDraI++8XybKXFJB2Si+L6XKd4r
         rgHw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276797; x=1797881597; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        b=kijD+e+Jfr3AGlHw15/yx8rO2IegMJc8EmOKvjMq92sCPFxLmJWIKMW3xPXCCLD/KW
         jEyzaJxhCzWxacN3Jbl33NqQuzDBSp9Be3QVB0E/n27la5QXky30ke82SYTCOlVrxvCg
         42eGgyV+fuRtOny2zuruBrscHKEUzIIDemd679eNSBKLeAIdo9fXKkC7I5Dv1wsWH27m
         8/J7fSRzKmGFYQqf+G5fJFjeBr6G5h01jIzfVG2BOYeK4dibG89Y3m7esi6gXyW77QUE
         S5mVreqtvbqzI8CHPnAUNxd97GGi8DjKiIx4YwYZiqZbgWDpDzL6s53lZ1kH2O8cr6am
         EDyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276797; x=1797881597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iDP4sKJePHxOr3f+C+77c9g4XNB+GuJyuNksMTcoHbk=;
        b=1dQyAETOhLB+kmBq+DlMhstWSZ/872fWcZHlS7097Qm+9h9GDa1pHc3/vpJt5zTVHb
         /uktolYebtZ1avwvX2/FB1Khvm/cqZImFu0PYmlnkMN+Ilq96ZMBys/eaPaIcEN3SmXD
         oFhJlC7tolF13RIddR9zQb+wD9eix9oRbQxehbvj6mdUMd0bfZgpx2X3sIO6p4bbdGLd
         afU3LymKzrxozDhZRo6BahpAUnVy4q2C4mSUzJIJYi1JZeA68zqUmldhid8gOkeX2vwL
         CKMvN7dtgvK84fKn4dVACFltbnfbv1n4pn92CadLhGYsixRP8KT3ZQ7Th4h8jhydnVaC
         swhA==
X-Forwarded-Encrypted: i=1; AL+hErGK+uG90zH/WpUcrRoQYj7VdjJmWmnLl2KBIhqWSlPCo+x8Jm57fSd4JhOsPMW6AWVV/+QPyFVMMK7cbhI=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGIeb8LEShvQBapPCr6Xlz06wfYZkDNE83eE8ZAdAbONlDtGlGf
	pcQdH0GgWqXvGJyHZenpLaQ61hIAI+f44MLkOXUZDRZDlKlu9oEBKbHdVw3WLOSpUJ87IsH71Q3
	gOQorn1g4LYdPU3DP67s2ue+0D+JDl38=
X-Gm-Gg: AZFdTZcGphV7CGS4x8GELgKwdAFh1p3eCeGcz+Jjrs7Lk7tmyOa8ZF8m1ihInzlqLb0
	q7Z1YGbhOc7ir7MRFeI8iQjL1kRKskZ5HswXNLIbmBRpHYQTCj8bSt934WvqDkZMon8jKUOvAc1
	yZInC3Suk5VLTZ5GHX+s2lNPqyZEuc6nuzYai4Fu544OJmllaV2vEug0xnD8xwK8hz1yLLFBBTW
	EE41sem9QPrV0xaXX0i8Ljb4GwIZ9ybvI8b+Q1ZEWY0viGmapbAexMCbRu/SH8Pyk0LOnuqx8Sq
	3gnyVojGfFeewk7hnAoxpI91HxXJgv9laODFKzP4x8NJLoXd0l1H8rbuu0RpyNfvhVJiYYu3k+E
	TYHVE2YC20b2P6I7lGDJRK6i3ohLKVuZg6uin//snfb6yxbG3++DAyPAs9sEdy+r9+XNIzJEmzC
	wra/3BOjzIXN+tAvWgFOO9wwjc9402RfwQkCv8JcfhcI/U7coZ3J5ZgIwTG8KerG3enWw9
X-Received: by 2002:a05:6512:ac1:b0:5c3:a4f0:a70f with SMTP id
 2adb3069b0e04-5c53e8bee14mr6623e87.8.1797276796705; Mon, 14 Dec 2026 11:33:16
 -0800 (PST)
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
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-9-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-9-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:33:04 -0500
X-Gm-Features: Aa3M54oLIwqXpxFXLXud_jHduqYUPtvXPEP3MtsecIvneUd-HHQYn1QE-WCYtKg
Message-ID: <CAEdQ38E0=UcSrYWYeAOGqNZzFnMmNCp85zvc3sowpeBxZVs1_g@mail.gmail.com>
Subject: Re: [PATCH v4 8/9] powerpc/cacheinfo: Move to generic cacheinfo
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 5:45=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> @@ -6,10 +6,11 @@
>   * Copyright (C) 2010 IBM Corporation
>   */
>
> -
>  #define pr_fmt(fmt) "mobility: " fmt
>
> +#include <linux/cacheinfo.h>
>  #include <linux/cpu.h>
> +#include <linux/cpuhplock.h>

<linux/cpu.h> already includes <linux/cpuhplock.h>. The removed blank
line above pr_fmt is unrelated to this patch.

> @@ -367,20 +367,20 @@ void post_mobility_fixup(void)
>        * We don't want CPUs to go online/offline while the device
>        * tree is being updated.
>        */
> -     cpus_read_lock();
>
> +     cpus_read_lock();
>       /*
>        * It's common for the destination firmware to replace cache

This separates the comment from the cpus_read_lock() call it
describes. I think the original layout should stay.

