Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E272606A31F
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=chmkab+Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpF9J47Bjz30FP;
	Tue, 15 Dec 2026 09:24:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1245"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797287092;
	cv=none; b=lEpqW7oV9T/p13N8vITHytrHXjOme3jbIFnRwEn5GL5SdAVQfXN1cB6FGIhJD6S5qxrSmBygmi7JB8SmWYBlNmWpVxwC7u8VomXxPaADcyPaXQffD4H5mcuotHAjavPQ4iSmszpfHdz/jzIz9HvEZqYind1A0k4Ru3w7n+ExfDj6qPUD9qd2vf0Bi2OWX43Zd+kBJNEcFTRkYLmRemURtdsNRHhamM6OsTVadqq+h5LazHV2kVtsCkmH6u9U2R+yLT47/ct8y+V4PPHOSOHCx5b1dTD7mn0btXcgM25V7vHhaPkiLj23RGcOaMo+JEYQxu432vKI1UgHxHgLmkO6cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797287092; c=relaxed/relaxed;
	bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
	h=Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:
	 To:Cc:Content-Type; b=g2CqJlbb2kt3rZYaEKDvZW1cJNyq8Oh4kHYCZF6amKmxvyua1D5XxZNGbW50nyTujF0p5wqpJz9RWgapkn1ECoFJ2F38aOqhzY9n2SUk5uUxrGS0nvik1oKzS2ZKV11Cq+6vM3qKCtZU+QVWN88KRwiN5pZ8impVJ5IDgP0Dh8+LEh2nwc32y74q5pxzDx7FgYptHVjDhZQ2Q+DiLRJ99WXKGYCnxI6Ui51W79L37LYbDdLrZH66DEZtal/DLPt1ogtMxtMMP8W7WcQ2jYb93piHIRSQY7AgX2LbCzIFVN6lOs69iFXjQz3Y34AGwkxZBcJbNYRCcAAez6+bysD41g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=chmkab+Z; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1245; helo=mail-dl1-x1245.google.com; envelope-from=3r2wgawukdgomtsqvowwotm.kwutqvcfxxk-lmdtqaba.whtija.wzo@flex--elkin.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=chmkab+Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--elkin.bounces.google.com (client-ip=2607:f8b0:4864:20::1245; helo=mail-dl1-x1245.google.com; envelope-from=3r2wgawukdgomtsqvowwotm.kwutqvcfxxk-lmdtqaba.whtija.wzo@flex--elkin.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1245.google.com (mail-dl1-x1245.google.com [IPv6:2607:f8b0:4864:20::1245])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpF9H2jlDz2y06
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 09:24:50 +1100 (AEDT)
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b77be1cc6dso134004c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 14:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287088; x=1797891888; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
        b=chmkab+ZBrmBMIlgWJuDQ/dKupSY3lk2o7zhcRl290tdXDaoemC59B7MUWxLBgObdd
         gOvBJ0VaCXZ3D9teRa2gfAVfZ3RNviPgHCEPNFHDM8/MtrCXW78cFhVvnYdKjql9zwZl
         yvBLgYs9mQRWX8JHVejhXs++9MdfAl7t1wuMXd+449d/Hy9WozO2C3JSCQzDR31dirRg
         J/HiwYDalHed1Qo7qHk57qDZyqDTQDmeGGReZrDrROtc70H2ytNlANuOAWriNPDBrVdK
         F60sm1rirD29FpIuQWXD7jdMwmW05LnoSd7D/SBUf1iJBcacxDsMBtrQaAPysEtLNZ3c
         iU5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287088; x=1797891888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLzjTTww1tGQnASBDGVU2elDN4yREYpX+tfuN1BCrO0=;
        b=S1HjNTAazr8PzVS8lvjycT21x44bwmh4Blz96UL7WrK/glA3aUTY9zhFVq38Svh2kq
         vvmq1gBMfLiH8v+HILFJOBBz7Qm1bjyeRUWpWoRDpMecGWdOyJs/bx/mvjVTmFA8w5yy
         rX7MQzAL6QB2CEELO9K2GjjtXgROYkLRvnetTJGf589paZqnSqJsRdGuTOeIu8tXjBzm
         XAgE3tOGrSG5FmL92/WQ4i5Aa1rGfnNCMRu2DMDGn1TI3K5djyQ/6uvCO+oRilV7SdKU
         Onruy+EuaamPUH+bCkKiFk2KF7Q9JkYnzOlI8J/qB/troG5D2xNA42Z7/9qhXK5SLnfB
         vGNQ==
X-Forwarded-Encrypted: i=1; AL+hErHCWlH38KDbdq9wlG8SWdHQXUB6SHKAUF2Qgf4Kx17h73ldTr1LRD26diXUXpanUFOLw7JPwQF4C+gDsEY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/yuFNP8c3oF+1oAjdqZSuWX82mOXHltadcoCFf2XplE1mMejW5
	l9vuuOPSyqIVu9dd2aXGtIFtiW5IjIkPV4eXKdlMAhkumXbrOYkEDFl36iiNTjt4VyyTVUwza1y
	VHA==
X-Received: from dlar27.prod.google.com ([2002:a05:701b:21db:b0:1b5:f910:ce1a])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc91:20b0:1b7:3ad5:7c45
 with SMTP id a92af1059eb24-1b783bf4fa2mr38330c88.15.1797287087181; Mon, 14
 Dec 2026 14:24:47 -0800 (PST)
Date: Mon, 14 Dec 2026 22:24:43 +0000
In-Reply-To: <2026121427-angelic-release-e0f8@gregkh>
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
Mime-Version: 1.0
References: <2026121427-angelic-release-e0f8@gregkh>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222443.2469120-1-elkin@google.com>
Subject: Re: [PATCH] tty: hvc: avoid publishing ERR_PTR or waking NULL hvc_task
From: Elkin Cruz <elkin@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14, Greg Kroah-Hartman wrote:
> With the changes here, you have to find, and then test, this on real
> hardware before we can take it.
>
> thanks,
>
> greg k-h

Understood. I don't have access to real HVC hardware to test this on, so
please drop this patch.

Thanks,
Elkin

