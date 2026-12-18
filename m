Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C27606A32E
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 19:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS9Pf0Ol
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrddn5Bz4z2y32;
	Sat, 19 Dec 2026 06:54:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::62b" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797614803;
	cv=pass; b=RlCjOkchAyN3xuPDo6nwimg6TBokPtlK0CtiNHeYpSxVEhKcBYQuSreQEhEXWKoCU+1Jsp/zATNvF7s4qq35qewvRSdIyiVYLiR5vXq4iSers8EC0XrhMat/W0O00mioSzPK1waE1mazGe4/ujoKyEo0YGC5O5xi37ZAHridMwnEhWeOvR9Y0foR2WlBI1TuU55FBJk6EaoUGFUZnY7ooREw7pJLHFh84t8OJRhXHzEa5ujlpuB2KKUbc6nXTFk7jvs+1IUF6pV7rWlC88ChgyuV0PxUxhX/juD6bn3FrEjjRTQNomvdY6RJ+SgQcXJGk4IfmS+gYYwwd6ZhwpM/Ig==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797614803; c=relaxed/relaxed;
	bh=vnQfIQOHpjAkugMGNbd1QUXFpAOw4kUjvSvR/IQhfPE=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=k41BlPvDTR+8F+umWHrlEotHr6mpGenhS9T6nkjQns9Cc3qnUOpW2EWNRdGANkLKuQOTxZX/l7i7LbIOgSh/P+ZXqVXfLGp7WjCgalHvuIVqG6ValMf9O2ahvZoPJmgIRvx1mpZrGik2+jnV/pgqOQ7cKsD98af53i4Od3QmNGwVJsi1w9ro5kwfdIuUxyGflHoUQjtE7wMZAI4g0Rt2WWcUMqyEYKbf5YJ6F8x6CS6mA8uUCbSn4vJeuFg9xB5gjkVa0sRKo4hPXR9JxqG0yzpTlRt/y4s+jkJyBMkoreY3GqJmgvahX7HSBlC4rVjhUuqvBWdh8R7ppvsM/yb3wg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS9Pf0Ol; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com; envelope-from=sergiydjan@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KS9Pf0Ol;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com; envelope-from=sergiydjan@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com [IPv6:2a00:1450:4864:20::62b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrZMR0pJMz3bqZ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 04:26:42 +1100 (AEDT)
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso387780366b.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 09:26:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614799; cv=none;
        d=google.com; s=arc-20260327;
        b=mRiqeQgnV+vYj5jwer/eBFuDDmm+GYu/Hz6dQ9pRVVr8nmJOOVjvds9BM3MgpCorvc
         IM8tq6E9sjnwmkP3JWJVot7lRaaMCcFTtLa+o88yMIE4vFITJVwVbqYng2vN5iP72Vug
         Wv+lLK38dK3XI2mh7m4qqrgYn+7/25fuQZnui2MpZiT4CHOwmWIuOptdLj84MnRykFfH
         bSPIwrwzGdlRC/WQQTPHRkjy5EFhs7/eB3D17OcZbM9Oy2FlT1cdLwV3qCdiMgx5maUe
         N97IDieCWVy2N3JRScWdxhR2BhwYUwSsZtr6oIMQJ/TYWwxSaQYltLEDfF3GiGu6Gr3r
         zgXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vnQfIQOHpjAkugMGNbd1QUXFpAOw4kUjvSvR/IQhfPE=;
        fh=Tae2IAbv8pOXqIJgA48f7r8qlKiLNqoObMuniGthnk4=;
        b=c3n9dynSiFgoijBoTRXUPdW8K0NXEviR6LFjm+9b0wR6w9ylujCW8mTYp0nruKtDhY
         F+eKeFwD7pjC5JYhfolAMcTEaX2qBRou0HDlsx7NrYGoXUKvm3UgkmB9YSYPQYFqlpzc
         dm4hnNCULNSNQ78KfrIQmrwAB2Nj+Ln6Dl16z7i3wFwDokLvaZvIPTvSuqHR1VQhl0gy
         3lixZPq8xEZxxfkcIdJT93vkvtJa7+sLb2uS0TYa6gv63RVcRLzHbqXjBEFZTwzRO6qs
         zEAunBrWAemv8vzxYBeiBXRXvmL/otyIbkuiF07qSWotuW2v2796Tvibtfvh9XXlerZ2
         rmLg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614799; x=1798219599; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vnQfIQOHpjAkugMGNbd1QUXFpAOw4kUjvSvR/IQhfPE=;
        b=KS9Pf0Olj6fEGyezv+KDuAUUwvydOjKh/bZKB1kQ06YjN8fyCoxf6uNxWHwHmKoR8v
         b+YI4OutmVkH+h/ciDnMW535BXHKCYGUNChFS8Yiu8L5PdUam9B0w/jr4pLiSYljFJpC
         aUGpzyNN1DwGL5JS2Gg8b06yZfpkv1QnECF6kiym7KICUH82qckABvmMLn643iALoZYq
         b7q3VyqKZ0iEiRI+Yv3+6nMypJmpEGqP2MLbr/QQA5OksPepVA6Gqqnmdk4mfTa/QZfT
         EXjXNPS77Jgdd2psVgsQDokSIFvAQhJ96LuF6v20yATJe9zBR8sPGZoOiuHPG38lVntw
         eWRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614799; x=1798219599;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vnQfIQOHpjAkugMGNbd1QUXFpAOw4kUjvSvR/IQhfPE=;
        b=YrYIKuSi3by8P+QR2RcCyxYc3kmn/RjF0TE4TLMboF7y/n6dVTD1NvEtczWc1darbf
         7cvVcchsOWzFABZyaVHl0YQvrcIOKeO3sM30m5xB6FalLRLkgFrUs2/Xk9Sfg0UHX37C
         HqMMn9qo+8UoxM/2nbOUjdBV66hYR5pVjrIlP4BjcBn9zYwJPrnBYOdXCv13m966jSqI
         YyUZ/VC6PtizBAlmPbBEY3D07BUBr1miT7oPhPTn85CGWXzOGzdCkzqg+M5lLMKDIfGd
         X+Ct5NL/Iqv/kuOHmkC/PMp5ze/TBxKaHdHpilO+yWkaSIo7VDDLwv4w0fns5IsY8yDU
         ADtw==
X-Forwarded-Encrypted: i=1; AL+hErE2Y1WyHQnb4/NaLdAGwumDM8ZupqTelys8yMkklu4UmJUBCzmP6jwfd7aYMmp+gn4xQ9Lp+iGcmr9bxZg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEO0QsbVcirqgtafLE3edAauJYb2iTbOIdWx+FE9lyyJBSZWdEn
	KoHpCD87KW3MjrnfeAbLfXl0isVJIl7r5Y4YevtuBhtQocixe2hK1VofT3IEGxI+ctLkH03BvJ+
	O+BGcovluBmsnylSWM2GZ86fAj8aoCGM=
X-Gm-Gg: AZFdTZdlWVS5gu2Iag5JRfFHT2+Cpf9IayfcR0mxQHgNadbscQU15UWTpd/PjrebKJ1
	lzYf5vMDkECHAildFgDx0akVPtRtx+ASbMsulyxGiV8bQL6QFn2XzdYwabSSm/4iVfW+dljW8pE
	VQAX8KphnjvgXoWZDTLK6j8s8hFmAxtI2JV+6UHAp6303WYagbqS1PbqnBAxcXXKfcUiTZIigcC
	w7hqFxg8RA7vPWv8ahA3Tq2GvzuFmDwjZzKKjCwXp4z5idHiHnYHKkgn7O43CB2SjDAa1szBKxa
	iWe9ZrfcDYAG+m88JLf1xLcP5HCnaUI/g5dx3nNA0aiWGQY+zNQxHuFL4DpD6ZZtyO7sutulLxf
	kxBi5ETQUMV9mnv0yAFYmoSUGtxtqq6aA27IfzAeC/xilIqU9ZjjdGME7u0pkZd5KKOYyZilx+x
	jNraczVOFNszcJ
X-Received: by 2002:a17:906:794e:b0:c56:c702:9c1e with SMTP id
 a640c23a62f3a-c56c7035d01mr191849366b.4.1797614799380; Fri, 18 Dec 2026
 09:26:39 -0800 (PST)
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
From: Serhii Pylypchuk <sergiydjan@gmail.com>
Date: Fri, 18 Dec 2026 18:26:26 +0100
X-Gm-Features: Aa3M54ofdqywyVeEHzrZyABWLnHCO599vp5YuljBvicy4lLYH25XdChwngAj-ao
Message-ID: <CAM6ZSYxAbLP6OvLA8v6izU87kk75XtT3wfae5bFFCVhnEKpS9A@mail.gmail.com>
Subject: [BUG] misc: ibmvmc: copy_from_user() called under spin_lock_irqsave()
 in ibmvmc_write()
To: Brad Warrum <bwarrum@linux.ibm.com>, Ritu Agarwal <rituagar@linux.ibm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="0000000000008f653f0662ebcfc4"
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000008f653f0662ebcfc4
Content-Type: text/plain; charset="UTF-8"

Hi,

While auditing drivers/misc/ibmvmc.c on mainline (commit 93204efc9), I
noticed that ibmvmc_write() acquires spin_lock_irqsave(&hmc->lock, flags)
at line 1062 and holds it until out: at line 1142, while calling
copy_from_user() and mark_inode_dirty() inside the critical section:

  drivers/misc/ibmvmc.c:1062:
      spin_lock_irqsave(&hmc->lock, flags);
      ...
  drivers/misc/ibmvmc.c:1112-1128:
      while (c > 0) {
          bytes = min_t(size_t, c, vmc_buffer->size);

          bytes -= copy_from_user(buf, p, bytes);
          if (!bytes) {
              ret = -EFAULT;
              goto out;
          }
          c -= bytes;
          p += bytes;
      }
      if (p == buffer)
          goto out;

      inode = file_inode(file);
      inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
      mark_inode_dirty(inode);
      ...
  drivers/misc/ibmvmc.c:1142:
      spin_unlock_irqrestore(&hmc->lock, flags);

Two issues in this path:

1. copy_from_user() may fault and sleep, which is invalid while holding
   hmc->lock with interrupts disabled ("BUG: sleeping function called
   from invalid context" / deadlock). mark_inode_dirty() is also called
   under the same spinlock.
2. Inside the while (c > 0) loop, `buf` is never incremented by `bytes`.
   If copy_from_user() makes partial progress or copies multiple chunks,
   the next iteration overwrites `buf` starting at offset 0.

Suggested direction: copy user data into a kernel buffer before taking
hmc->lock (or drop/reacquire hmc->lock around copy_from_user() while
keeping vmc_buffer reserved), move mark_inode_dirty() outside the lock,
and advance `buf += bytes` in the loop.

(Found via a local static analysis tool; not tested on hardware.)

Best regards,
Serhii Pylypchuk

--0000000000008f653f0662ebcfc4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<br><br>While auditing drivers/misc/ibmvmc.c on mainlin=
e (commit 93204efc9), I<br>noticed that ibmvmc_write() acquires spin_lock_i=
rqsave(&amp;hmc-&gt;lock, flags)<br>at line 1062 and holds it until out: at=
 line 1142, while calling<br>copy_from_user() and mark_inode_dirty() inside=
 the critical section:<br><br>=C2=A0 drivers/misc/ibmvmc.c:1062:<br>=C2=A0 =
=C2=A0 =C2=A0 spin_lock_irqsave(&amp;hmc-&gt;lock, flags);<br>=C2=A0 =C2=A0=
 =C2=A0 ...<br>=C2=A0 drivers/misc/ibmvmc.c:1112-1128:<br>=C2=A0 =C2=A0 =C2=
=A0 while (c &gt; 0) {<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bytes =3D min_=
t(size_t, c, vmc_buffer-&gt;size);<br><br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 bytes -=3D copy_from_user(buf, p, bytes);<br>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (!bytes) {<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 ret =3D -EFAULT;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 go=
to out;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 c -=3D bytes;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 p +=3D bytes=
;<br>=C2=A0 =C2=A0 =C2=A0 }<br>=C2=A0 =C2=A0 =C2=A0 if (p =3D=3D buffer)<br=
>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto out;<br><br>=C2=A0 =C2=A0 =C2=A0 i=
node =3D file_inode(file);<br>=C2=A0 =C2=A0 =C2=A0 inode_set_mtime_to_ts(in=
ode, inode_set_ctime_current(inode));<br>=C2=A0 =C2=A0 =C2=A0 mark_inode_di=
rty(inode);<br>=C2=A0 =C2=A0 =C2=A0 ...<br>=C2=A0 drivers/misc/ibmvmc.c:114=
2:<br>=C2=A0 =C2=A0 =C2=A0 spin_unlock_irqrestore(&amp;hmc-&gt;lock, flags)=
;<br><br>Two issues in this path:<br><br>1. copy_from_user() may fault and =
sleep, which is invalid while holding<br>=C2=A0 =C2=A0hmc-&gt;lock with int=
errupts disabled (&quot;BUG: sleeping function called<br>=C2=A0 =C2=A0from =
invalid context&quot; / deadlock). mark_inode_dirty() is also called<br>=C2=
=A0 =C2=A0under the same spinlock.<br>2. Inside the while (c &gt; 0) loop, =
`buf` is never incremented by `bytes`.<br>=C2=A0 =C2=A0If copy_from_user() =
makes partial progress or copies multiple chunks,<br>=C2=A0 =C2=A0the next =
iteration overwrites `buf` starting at offset 0.<br><br>Suggested direction=
: copy user data into a kernel buffer before taking<br>hmc-&gt;lock (or dro=
p/reacquire hmc-&gt;lock around copy_from_user() while<br>keeping vmc_buffe=
r reserved), move mark_inode_dirty() outside the lock,<br>and advance `buf =
+=3D bytes` in the loop.<br><br>(Found via a local static analysis tool; no=
t tested on hardware.)<br><br>Best regards,<br>Serhii Pylypchuk</div>

--0000000000008f653f0662ebcfc4--

