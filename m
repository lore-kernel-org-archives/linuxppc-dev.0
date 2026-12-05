Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2604606A322
	for <linuxppc-dev@archiver.kernel.org>; Sat,  5 Dec 2026 15:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXdSpvGe
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhXPP3gRzz2yHD;
	Sun, 06 Dec 2026 02:30:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1332"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796458856;
	cv=none; b=PoCC5nqwhJrff4JmSVSHyD5hwcOvNDsq+QWCE2tmztS39TY+fmN1cAYcPSNjSYC5RqWgqdHJikTm2UnRYoXDV+1qw1fsj4rdpwAgczOMkYcAm0Tk9AL1lIyItzg+xMU+ujqbwNv+UvGz4t7NEpyNkkcZE8f+7T4ccP1zOSHeC5jsf1FJxCoo1K29MFLP0aFn8WFo7LYogxxl/VQ8seGGtm5+W/+7spXPLjFlQXDEUHI/R5xQN3Biozb64sovFCVErhMR3aWfMSX0HUTLdD8p6YYDzo7mTwv/Javh4FVEvn2OFo3WuTxR5Tpcn0xhKNNCcAZ2f9H3RGDrk2OcgtP60Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796458856; c=relaxed/relaxed;
	bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 MIME-Version; b=VmU25v4YdPqjmf8gvkR4mBO+AhUv5AUk8BGAd3oM9HoW3YEiCbwjjgZ6cAGHYHNMJPNsrmjZbxSzfHIcAl5cKCB2J+oVNM6uqPzHBlhD2wX1MCaZwuLelecPz86jcYMf/JEt237e90xMnnmVMDsk2MGa1FwW0gx2yZkGg+b6PDjDBo6FMTTT7gk4PAWM/QO5xOd4X5GaYEMdzs34AsdMS2VeNOg+VGsiB+DQi2aszFaOt7bxaYnADqlemBuLD8blKY0BGWs91P92jLGBTCYKiXH82ue2ScSs2yGVruj9wAaUWJU9SmkChMhywUQv3QVUEGy9e0JQnAZZagmNcS58pA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXdSpvGe; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXdSpvGe;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=praneethb2002@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1332.google.com (mail-dy1-x1332.google.com [IPv6:2607:f8b0:4864:20::1332])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhLsg0Q4Dz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 19:20:54 +1100 (AEDT)
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-387486ad5abso2712782eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 00:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458851; x=1797063651; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
        b=vXdSpvGeFhzXC9BhEQ5fcgpRyo50l0IZCcxdhJUtnnk8L5GJSOT5J9VlKefztkfGGt
         V/h5MXuVfTNJ6pupph8AQjf5FTDDfOY1FdlXU/K8VCwLi7e12bUg7QWD3d3qCPeh3Scd
         by7naommxT8v75cVjBXEMs4Pjtp1yI4VSok+PI2bue3vTGOSzhL7cYMfFyYbaM+EQYV9
         quHraPodi+OW8UVQwbhNjfnxx54Ua7lQH/H9iHO/3iRiM2qL5CUXu9u7X3EeeWSf7m+w
         G1zhxai1qSHg+ORtOP7z6DNVDkpiKXWqe4EIMIDP5SE8pmqpthYYwoYcvMtXHV3mJSfu
         bl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458851; x=1797063651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
        b=dA0SDCh2Iyq26TkB+krWztRN42HhAz3dbWFbWiAMz+9tCORcdIF2HYtthq7dTxIp1e
         3HAdN1c5iKwWxKBAJYLQ6OxGcmfkMNr0bw4Wi+wIBnbQbh75HKveAuvUflUPUUyoqe8D
         Yof1CkKlb1/r7DG1QuIhwXfQuwGpgxmis85GtJLHxcQoxN1ZRoK6prKeTl9LaT08PFdw
         4Q2L8lY/3axwfdKrXstcF5vsIXG8GRL5z9Wtphu1rPyV8c0ZDWOcV2GHmi+rK34uoJdN
         Dux/BO+EzYnERfbz9jZdCVi4cG9ZFh5wOEnKQY3Qmk79sqnd9W9xe0K6hbhK/rY2wgzy
         IoSg==
X-Forwarded-Encrypted: i=1; AL+hErHp05gKL+JcxArYldibok2c46ZxWTJzpd3M5/N4iFjGJUFgOZxoC8aqELpo/oEa0LzAi3g2c8wlhrgNDuY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG1SJZvHbdXYWXYpWxI8bEbjdxckJjjGSlkR5Th6TkBxgyguw+X
	DguZXeIV1qp7lvMmcpLNUHC/4yoHPxOetF4yrjNNZ9WWy5qMU9Q7qfwA
X-Gm-Gg: AZFdTZdHJE0c+JZ5fB1x7dRGOb/0ZC3YTUJMC0FSiy6JBBFmNmb//rfrYoXojLjpqSQ
	HRCyCiQVUnW2flubJLla9OO9rYoufoVJjDqekLcicfVBbVXGO8a8EQjoaldlWtrT7L6QtejyfLZ
	910FngTyfhRMVSIKBYaMVC/n3I+1C8M9pY9qLpGrcx5Hv1geXyks4Pkl7jnpjn9bo54Hu64eSJH
	MR8Eyhe35w6Q+9MrDm8hcXoTdtlV7Iaa3GBZdx7JrhexsbClL99BryfGuTosPUVB5ApEuNUhIEY
	wkZmsLHuYXnueYtgtukEg1zW9+T/xOj/6XXy9PO4D5htrciOHngla9EA5c5zmk1/BPRa6EhPFs5
	cuFlrGBn3luGj4JKaGvI/NTzikrF6ch73npptKncRnApec49hAByKzmKClemaKWWIvvm9gUFc18
	J+ph6GINMGiQTrdQXLi+BvH4+RuawtYSoVWV9ghRuFrP513xzH+pjiM/lYT+/xwTe4jgqz6hYtx
	o2vhTvJPEsxTCx4ispj2p8kY4ISUczT6Ix3YYIc9wdJG4Qod19xHO7N8oaKRWu8HZB24WlW+N9b
	pi0z889Om6K4x1xMWmgjK7YSsR4c8LenrtiBUHGEO2LPXI8dEs3OLvXmF44lV4Rin68=
X-Received: by 2002:a05:7301:d806:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-3875215ef99mr4240010eec.13.1796458850918;
        Sat, 05 Dec 2026 00:20:50 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm16340708eec.26.2026.12.05.00.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:50 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 1/4] tty: hvsi: fix stack overread in hvsi_version_respond()
Date: Sat,  5 Dec 2026 00:20:46 -0800
Message-Id: <20261205082046.2596854-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251156@kernel.org>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <20261205063536.2519566-2-praneethb2002@gmail.com> <sashiko-outbox-251156@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 05 Dec 2026 06:53:13 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this be fixed in hvc_put_chars() instead of working around it in
> hvsi_version_respond() alone?

Yes. hvsi_query(), hvsi_set_mctrl(), hvsi_close_protocol(), the
hvsi_lib packets and hvc_poll_put_char() all pass less than 16 bytes.
Please drop this patch. I will send a powerpc patch instead, which copies
count bytes into a zeroed local buffer in hvc_put_chars():
"powerpc/pseries/hvconsole: Do not read past count in hvc_put_chars()".

